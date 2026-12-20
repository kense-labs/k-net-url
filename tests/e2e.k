import std;
import net_url from "..";

fn main() {
    assert(net_url::resolve("https://example.org/a/b", "../c?q=1") == "https://example.org/c?q=1"); assert(net_url::resolve("http://x/a/b?q", "#x") == "http://x/a/b?q#x"); let u, b = net_url::parse("http://bad:65536/"); assert(!b);
    assert(net_url::resolve("https://:80/a", "b") == "");
    var parsed = net_url::URL { .. }; let parsed2, ok = net_url::parse("https://example.org/a");
    parsed = parsed2; assert(ok && net_url::render(parsed) == "https://example.org/a");
    print("E2E OK");
}
