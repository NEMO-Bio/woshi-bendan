"""Run the teaching skill with DeepSeek. Omit the question for a chat session."""

import argparse
import json
import os
from http.client import HTTPException, HTTPSConnection
from pathlib import Path


SKILL = Path(__file__).resolve().parents[1] / "skills" / "woshi-bendan" / "SKILL.md"


def ask(messages, key):
    body = json.dumps({"model": "deepseek-flash", "messages": messages})
    headers = {"Authorization": f"Bearer {key}", "Content-Type": "application/json"}
    conn = HTTPSConnection("api.deepseek.com", timeout=120)
    try:
        conn.request("POST", "/chat/completions", body, headers)
        response = conn.getresponse()
        if response.status != 200:
            raise SystemExit(f"DeepSeek 请求失败（HTTP {response.status}）。")
        choice = json.load(response)["choices"][0]
        answer = choice["message"]["content"]
        if not isinstance(answer, str) or not answer.strip():
            raise SystemExit("DeepSeek 没有返回回答正文。")
        if choice.get("finish_reason") == "length":
            raise SystemExit("回答超过长度限制，请缩小问题范围再试。")
        return answer
    except (HTTPException, OSError):
        raise SystemExit("无法连接 DeepSeek 或请求超时。") from None
    except (ValueError, KeyError, IndexError, TypeError):
        raise SystemExit("请求或响应格式异常，请检查 API 配置。") from None
    finally:
        conn.close()


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("question", nargs="?")
    args = parser.parse_args()
    key = os.environ.get("DEEPSEEK_API_KEY", "").strip()
    if not key:
        parser.error("请先设置环境变量 DEEPSEEK_API_KEY。")
    try:
        prompt = SKILL.read_text(encoding="utf-8").split("\n---\n", 1)[1].strip()
    except (OSError, IndexError, UnicodeError):
        raise SystemExit("未能读取 SKILL.md，请保留仓库的目录结构。") from None

    messages = [{"role": "system", "content": prompt}]
    interactive = args.question is None
    while True:
        question = (input("> ") if interactive else args.question).strip()
        if not question or question == "/quit":
            break
        messages.append({"role": "user", "content": question})
        answer = ask(messages, key)
        print(answer)
        if not interactive:
            break
        messages.append({"role": "assistant", "content": answer})


if __name__ == "__main__":
    try:
        main()
    except (EOFError, KeyboardInterrupt):
        print()
