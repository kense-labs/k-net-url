import std;
import net_url from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 32 { let port = if i < 16 { i } else { 65512 + i }; let s = str("https://x:", port, "/a?x"); let u, ok = net_url::parse(s); law(i, i != 0 && i < 24, ok, !ok || net_url::render(u) == s); }
}
