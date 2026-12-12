import std;
import net_url from "..";

fn main() {
    assert(net_url::resolve("https://example.org/a/b", "../c?q=1") == "https://example.org/c?q=1"); assert(net_url::resolve("http://x/a/b?q", "#x") == "http://x/a/b?q#x"); let u, b = net_url::parse("http://bad:65536/"); assert(!b);
    print("E2E OK");
}
