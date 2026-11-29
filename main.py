"""Medium API 示例（Medium API in Python）。

  python main.py tag programming --out tag.csv                        # 标签文章 / tag articles
  python main.py author medium --out author.csv                       # 作者文章 / author articles
  python main.py publication better-programming --out publication.csv # 刊物文章 / publication articles
"""
import argparse

from everyinfra import fetch, report


def main():
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    sub = p.add_subparsers(dest="cmd", required=True)
    t = sub.add_parser("tag", help="标签下的文章 / articles under a tag")
    t.add_argument("tag")
    au = sub.add_parser("author", help="作者的文章 / an author's articles")
    au.add_argument("username")
    pu = sub.add_parser("publication", help="刊物的文章 / a publication's articles")
    pu.add_argument("publication")
    for x in (t, au, pu):
        x.add_argument("--out", help="存成 .csv 或 .json / write .csv or .json")
    a = p.parse_args()

    if a.cmd == "tag":
        rows, charged = fetch("tag", {"tag": a.tag})
    elif a.cmd == "author":
        rows, charged = fetch("user_posts", {"username": a.username})
    else:
        rows, charged = fetch("publication", {"publication": a.publication})
    report(rows, charged, a.out)


if __name__ == "__main__":
    main()
