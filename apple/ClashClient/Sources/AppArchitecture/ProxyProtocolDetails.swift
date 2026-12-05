import Foundation

struct ProxyProtocolDetailRow: Equatable, Identifiable, Sendable {
    enum Kind: Equatable, Sendable {
        case text
        case privateText
        case secret
        case toggle
    }

    let label: String
    let value: String
    let kind: Kind
     
     
     
     
    let key: String?

    init(label: String, value: String, kind: Kind = .text, key: String? = nil) {
        self.label = label
        self.value = value
        self.kind = kind
        self.key = key
    }

    var id: String { label }

    var searchableValue: String {
        switch kind {
        case .privateText, .secret:
            return "Configured"
        case .text, .toggle:
            return value
        }
    }
}

struct ProxyProtocolDetailSection: Equatable, Identifiable, Sendable {
    let title: String
    let rows: [ProxyProtocolDetailRow]

    var id: String { title }
}

struct ProxyProtocolDetails: Equatable, Sendable {
    let typeID: String
    let displayName: String
    let summary: String
    let sections: [ProxyProtocolDetailSection]
     
     
     
    let configurationJSON: String

    var visibleText: String {
        ([displayName, summary] + sections.flatMap { section in
            [section.title] + section.rows.flatMap { [$0.label, $0.searchableValue] }
        }).joined(separator: " ")
    }
}

struct ProxyProtocolSpecification: Equatable, Sendable {
    let typeID: String
    let displayName: String
    let summary: String
    let aliases: [String]
}

 
 
 
enum ProxyProtocolCatalog {
     
     
     
    static let coreTypeIDs = [
        "ss", "ssr", "socks5", "http", "vmess", "vless", "snell",
        "trojan", "hysteria", "hysteria2", "wireguard", "tuic",
        "gost-relay", "direct", "dns", "reject", "rematch", "ssh",
        "mieru", "anytls", "sudoku", "masque", "trusttunnel",
        "openvpn", "tailscale", "shadowquic", "zerotier", "easytier",
        "sntp-eclipse",
    ]

     
     
     
     
     
     
     
    static let walledTypeIDs: [String] = {
#if os(macOS)
        []
#else
        ["easytier"]
#endif
    }()

     
     
     
    static let formalTypeIDs = coreTypeIDs.filter { !walledTypeIDs.contains($0) }

    static let specifications: [ProxyProtocolSpecification] =
        allSpecifications.filter { !walledTypeIDs.contains($0.typeID) }

    private static let allSpecifications: [ProxyProtocolSpecification] = [
        .init(typeID: "ss", displayName: "Shadowsocks", summary: "Encrypted TCP and UDP proxy using a selected Shadowsocks cipher.", aliases: ["shadowsocks"]),
        .init(typeID: "ssr", displayName: "ShadowsocksR", summary: "Legacy ShadowsocksR outbound with protocol and obfuscation layers.", aliases: ["shadowsocksr"]),
        .init(typeID: "socks5", displayName: "SOCKS5", summary: "SOCKS5 upstream with optional authentication, TLS, and UDP relay.", aliases: ["socks"]),
        .init(typeID: "http", displayName: "HTTP", summary: "HTTP CONNECT upstream with optional authentication and TLS.", aliases: ["http proxy"]),
        .init(typeID: "vmess", displayName: "VMess", summary: "VMess outbound with selectable transport, TLS, Reality, and packet modes.", aliases: []),
        .init(typeID: "vless", displayName: "VLESS", summary: "VLESS outbound with flow, transport, TLS, Reality, and packet modes.", aliases: []),
        .init(typeID: "snell", displayName: "Snell", summary: "Snell encrypted proxy with versioned protocol and optional obfuscation.", aliases: []),
        .init(typeID: "trojan", displayName: "Trojan", summary: "TLS-oriented Trojan proxy with optional WebSocket or gRPC transport.", aliases: []),
        .init(typeID: "hysteria", displayName: "Hysteria", summary: "QUIC-based Hysteria v1 outbound with bandwidth and receive-window tuning.", aliases: ["hysteria1"]),
        .init(typeID: "hysteria2", displayName: "Hysteria 2", summary: "Hysteria v2 QUIC outbound with port hopping, obfuscation, and congestion tuning.", aliases: ["hy2", "hysteria 2"]),
        .init(typeID: "wireguard", displayName: "WireGuard", summary: "WireGuard tunnel outbound with one or more peers and optional remote DNS.", aliases: ["wire guard"]),
        .init(typeID: "tuic", displayName: "TUIC", summary: "QUIC-based TUIC outbound with UDP relay and congestion-control options.", aliases: []),
        .init(typeID: "gost-relay", displayName: "GOST Relay", summary: "GOST-compatible relay outbound with optional TLS, multiplexing, and UDP.", aliases: ["gost relay", "gostrelay"]),
        .init(typeID: "direct", displayName: "Direct", summary: "Sends traffic directly to its destination without a proxy server.", aliases: ["direct connection"]),
        .init(typeID: "dns", displayName: "DNS", summary: "Routes matched DNS traffic through the core's DNS outbound.", aliases: []),
        .init(typeID: "reject", displayName: "Reject", summary: "Rejects matched traffic instead of opening an outbound connection.", aliases: ["reject-drop", "reject drop"]),
        .init(typeID: "rematch", displayName: "Rematch", summary: "Returns matching to a configured rule or sub-rule target.", aliases: []),
        .init(typeID: "ssh", displayName: "SSH", summary: "TCP proxying through an authenticated SSH connection.", aliases: []),
        .init(typeID: "mieru", displayName: "Mieru", summary: "Mieru proxy with TCP or UDP transport and multiplexing controls.", aliases: []),
        .init(typeID: "anytls", displayName: "AnyTLS", summary: "TLS proxy with session-pool controls and optional UDP support.", aliases: ["any tls"]),
        .init(typeID: "sudoku", displayName: "Sudoku", summary: "Sudoku encrypted transport with padding, table, and optional HTTP masking.", aliases: []),
        .init(typeID: "masque", displayName: "MASQUE", summary: "HTTP/3 MASQUE tunnel with key-based authentication and tunnel addressing.", aliases: []),
        .init(typeID: "trusttunnel", displayName: "TrustTunnel", summary: "TrustTunnel outbound with TLS, QUIC, health checks, and stream reuse.", aliases: ["trust tunnel"]),
        .init(typeID: "openvpn", displayName: "OpenVPN", summary: "OpenVPN client tunnel with certificate, cipher, keepalive, and MTU options.", aliases: ["open vpn"]),
        .init(typeID: "tailscale", displayName: "Tailscale", summary: "Embedded tsnet outbound for tailnet routes and optional exit-node use.", aliases: ["tail scale"]),
        .init(typeID: "shadowquic", displayName: "ShadowQUIC", summary: "QUIC outbound with username/password auth (JLS-forced) and congestion-control tuning.", aliases: ["shadow quic"]),
        .init(typeID: "zerotier", displayName: "ZeroTier", summary: "Embedded ZeroTier outbound that joins a network and routes through it.", aliases: ["zero tier"]),
        .init(typeID: "easytier", displayName: "EasyTier", summary: "Embedded EasyTier mesh outbound that joins a network by name and secret and routes through its peers.", aliases: ["easy tier"]),
        .init(typeID: "sntp-eclipse", displayName: "SNTP Eclipse", summary: "SNTP Eclipse v3-native encrypted TCP and UDP outbound with dual-ECDH handshake.", aliases: ["sntp eclipse", "sntpeclipse"]),
    ]

    private static let lookup: [String: ProxyProtocolSpecification] = {
        var result: [String: ProxyProtocolSpecification] = [:]
        for item in allSpecifications {
            for value in [item.typeID, item.displayName] + item.aliases {
                result[normalize(value)] = item
            }
        }
        return result
    }()

    static func specification(for rawType: String) -> ProxyProtocolSpecification? {
        lookup[normalize(rawType)]
    }

    static func details(for mapping: [String: Any]) -> ProxyProtocolDetails? {
        guard let rawType = mapping["type"] as? String,
              let specification = specification(for: rawType) else { return nil }

        var sections: [ProxyProtocolDetailSection] = []

        let connectionRows = connectionRows(mapping)
        if !connectionRows.isEmpty {
            sections.append(.init(title: "Server Information", rows: connectionRows))
        }

        let authenticationRows = authenticationRows(mapping)
        if !authenticationRows.isEmpty {
            sections.append(.init(title: "Authentication", rows: authenticationRows))
        }

        let protocolRows = protocolRows(for: specification.typeID, mapping: mapping)
        if !protocolRows.isEmpty {
            sections.append(.init(title: sectionTitle(for: specification.typeID), rows: protocolRows))
        }

        let securityRows = securityRows(mapping)
        if !securityRows.isEmpty {
            sections.append(.init(title: "TLS & Security", rows: securityRows))
        }

        let transportRows = transportRows(mapping)
        if !transportRows.isEmpty {
            sections.append(.init(title: "Transport", rows: transportRows))
        }

        let dialerRows = dialerRows(mapping)
        if !dialerRows.isEmpty {
            sections.append(.init(title: "Dialing", rows: dialerRows))
        }

        return ProxyProtocolDetails(
            typeID: specification.typeID,
            displayName: specification.displayName,
            summary: specification.summary,
            sections: sections,
            configurationJSON: configurationJSON(mapping)
        )
    }

    static func mapping(from configurationJSON: String) -> [String: Any]? {
        try? JSONSerialization.jsonObject(with: Data(configurationJSON.utf8)) as? [String: Any]
    }

    private static func configurationJSON(_ mapping: [String: Any]) -> String {
        guard JSONSerialization.isValidJSONObject(mapping),
              let data = try? JSONSerialization.data(
                withJSONObject: mapping,
                options: [.sortedKeys]
              ) else { return "{}" }
        return String(decoding: data, as: UTF8.self)
    }

     
     
    static let simulatedConfigurations: [[String: Any]] = [
        ["name": "Shadowsocks Demo", "type": "ss", "server": "ss.example", "port": 443, "cipher": "2022-blake3-aes-128-gcm", "password": "configured-secret", "udp": true, "plugin": "v2ray-plugin", "plugin-opts": ["mode": "websocket", "host": "cdn.example", "path": "/proxy", "tls": true], "udp-over-tcp": true, "udp-over-tcp-version": 2, "client-fingerprint": "ios", "tfo": true, "ip-version": "dual"],
        ["name": "ShadowsocksR Demo", "type": "ssr", "server": "ssr.example", "port": 8443, "cipher": "aes-256-gcm", "protocol": "auth_sha1_v4", "protocol-param": "configured-parameter", "obfs": "tls1.2_ticket_auth", "obfs-param": "cdn.example", "password": "configured-secret", "udp": true, "ip-version": "ipv4-prefer"],
        ["name": "SOCKS5 Demo", "type": "socks5", "server": "socks.example", "port": 1080, "username": "configured-user", "password": "configured-secret", "tls": true, "udp": true, "skip-cert-verify": false, "fingerprint": "configured-fingerprint", "tfo": true],
        ["name": "HTTP Demo", "type": "http", "server": "http.example", "port": 443, "username": "configured-user", "password": "configured-secret", "tls": true, "sni": "proxy.example", "headers": ["User-Agent": "Clash"], "skip-cert-verify": false, "mptcp": true],
        ["name": "VMess Demo", "type": "vmess", "server": "vmess.example", "port": 443, "uuid": "configured-identity", "alterId": 0, "cipher": "auto", "network": "ws", "tls": true, "servername": "edge.example", "udp": true, "packet-encoding": "xudp", "xudp": true, "global-padding": true, "authenticated-length": true, "client-fingerprint": "ios", "ws-opts": ["path": "/gateway", "max-early-data": 2048, "early-data-header-name": "Sec-WebSocket-Protocol"]],
        ["name": "VLESS Demo", "type": "vless", "server": "vless.example", "port": 443, "uuid": "configured-identity", "flow": "xtls-rprx-vision", "network": "xhttp", "tls": true, "servername": "edge.example", "udp": true, "encryption": "none", "packet-encoding": "xudp", "xudp": true, "client-fingerprint": "ios", "reality-opts": ["public-key": "configured-key", "short-id": "configured-short-id"], "xhttp-opts": ["mode": "auto", "host": "cdn.example", "path": "/api"]],
        ["name": "Snell Demo", "type": "snell", "server": "snell.example", "port": 44046, "psk": "configured-secret", "version": 4, "udp": true, "reuse": true, "client-fingerprint": "ios", "obfs-opts": ["mode": "shadow-tls", "host": "cdn.example", "version": 2]],
        ["name": "Trojan Demo", "type": "trojan", "server": "trojan.example", "port": 443, "password": "configured-secret", "network": "grpc", "sni": "edge.example", "udp": true, "alpn": ["h2"], "client-fingerprint": "ios", "grpc-opts": ["grpc-service-name": "configured-service", "ping-interval": 20, "max-connections": 4]],
        ["name": "Hysteria Demo", "type": "hysteria", "server": "hysteria.example", "ports": "443,8443", "protocol": "udp", "up": "50 Mbps", "down": "200 Mbps", "auth-str": "configured-secret", "obfs": "configured-obfuscation", "sni": "edge.example", "alpn": ["h3"], "fast-open": true, "recv-window-conn": 8_388_608, "recv-window": 16_777_216, "disable-mtu-discovery": false, "hop-interval": 30],
        ["name": "Hysteria 2 Demo", "type": "hysteria2", "server": "23fr.cloudfrontcdn.com", "port": 443, "ports": "40000-50000", "password": "configured-secret", "hop-interval": "30s", "up": "auto", "down": "auto", "obfs": "salamander", "obfs-password": "configured-secret", "obfs-min-packet-size": 64, "obfs-max-packet-size": 1400, "sni": "edge.example", "ech-opts": ["enable": false, "config": "", "query-server-name": ""], "skip-cert-verify": true, "fingerprint": "", "alpn": ["h3"], "cwnd": 64, "bbr-profile": "standard", "udp-mtu": 1200],
        ["name": "WireGuard Demo", "type": "wireguard", "server": "wireguard.example", "port": 51820, "private-key": "configured-private-key", "public-key": "configured-public-key", "pre-shared-key": "configured-secret", "ip": "172.16.0.2/32", "ipv6": "fd00::2/128", "mtu": 1280, "workers": 2, "udp": true, "persistent-keepalive": 25, "remote-dns-resolve": true, "dns": ["1.1.1.1"], "allowed-ips": ["0.0.0.0/0", "::/0"], "peers": [["server": "wireguard.example", "port": 51820, "public-key": "configured-public-key"]]],
        ["name": "TUIC Demo", "type": "tuic", "server": "tuic.example", "port": 443, "uuid": "configured-identity", "password": "configured-secret", "ip": "172.16.1.2", "heartbeat-interval": 10_000, "alpn": ["h3"], "udp-relay-mode": "native", "congestion-controller": "bbr", "reduce-rtt": true, "request-timeout": 8_000, "max-udp-relay-packet-size": 1200, "fast-open": true, "max-open-streams": 32, "udp-over-stream": true, "udp-over-stream-version": 2],
        ["name": "GOST Relay Demo", "type": "gost-relay", "server": "relay.example", "port": 443, "username": "configured-user", "password": "configured-secret", "forward": true, "tls": true, "sni": "relay.example", "client-fingerprint": "ios", "udp": true, "mux": true],
        ["name": "Direct Demo", "type": "direct", "ip-version": "dual"],
        ["name": "DNS Demo", "type": "dns", "ip-version": "ipv4-prefer"],
        ["name": "Reject Demo", "type": "reject"],
        ["name": "Rematch Demo", "type": "rematch", "target-rematch-name": "configured-target", "target-sub-rule": "configured-sub-rule"],
        ["name": "SSH Demo", "type": "ssh", "server": "ssh.example", "port": 22, "username": "configured-user", "password": "configured-secret", "private-key": "configured-private-key", "private-key-passphrase": "configured-secret", "host-key": ["configured-host-key"], "host-key-algorithms": ["ssh-ed25519"]],
        ["name": "Mieru Demo", "type": "mieru", "server": "mieru.example", "port-range": "20000-20100", "transport": "TCP", "username": "configured-user", "password": "configured-secret", "multiplexing": "MULTIPLEXING_HIGH", "handshake-mode": "HANDSHAKE_STANDARD", "traffic-pattern": "configured-profile", "udp": false],
        ["name": "AnyTLS Demo", "type": "anytls", "server": "anytls.example", "port": 443, "password": "configured-secret", "sni": "edge.example", "ech-opts": ["enable": false, "config": "", "query-server-name": ""], "client-fingerprint": "ios", "alpn": ["h2", "http/1.1"], "skip-cert-verify": true, "fingerprint": "configured-sha256", "certificate": "configured-certificate", "private-key": "configured-private-key", "udp": true, "idle-session-check-interval": 30, "idle-session-timeout": 300, "min-idle-session": 2, "tfo": true, "ip-version": "dual"],
        ["name": "Sudoku Demo", "type": "sudoku", "server": "sudoku.example", "port": 443, "key": "configured-secret", "aead-method": "aes-256-gcm", "padding-min": 8, "padding-max": 64, "table-type": "prefer_entropy", "enable-pure-downlink": true, "http-mask": true, "http-mask-mode": "auto", "http-mask-tls": true, "http-mask-host": "cdn.example", "path-root": "/proxy", "http-mask-multiplex": "auto"],
        ["name": "MASQUE Demo", "type": "masque", "server": "masque.example", "port": 443, "private-key": "configured-private-key", "public-key": "configured-public-key", "ip": "172.16.2.2", "ipv6": "fd00::3", "uri": "/.well-known/masque", "sni": "edge.example", "network": "udp", "mtu": 1280, "udp": true, "handshake-timeout": 8, "congestion-controller": "bbr", "cwnd": 64, "remote-dns-resolve": true, "dns": ["1.1.1.1"]],
        ["name": "TrustTunnel Demo", "type": "trusttunnel", "server": "trust.example", "port": 443, "username": "configured-user", "password": "configured-secret", "sni": "edge.example", "client-fingerprint": "ios", "alpn": ["h3"], "udp": true, "health-check": true, "quic": true, "congestion-controller": "bbr", "cwnd": 64, "max-connections": 4, "min-streams": 2, "max-streams": 16],
        ["name": "OpenVPN Demo", "type": "openvpn", "server": "openvpn.example", "port": 1194, "proto": "udp", "dev": "tun", "cipher": "AES-256-GCM", "auth": "SHA256", "ca": "configured-ca", "cert": "configured-cert", "key": "configured-key", "tls-crypt": "configured-secret", "username": "configured-user", "password": "configured-secret", "comp-lzo": "no", "ping": 10, "ping-restart": 60, "handshake-timeout": 15, "mtu": 1500, "udp": true, "remote-dns-resolve": true, "dns": ["1.1.1.1"]],
        ["name": "Tailscale Demo", "type": "tailscale", "auth-key": "configured-secret", "hostname": "clash-demo", "control-url": "https://control.example", "state-dir": "Configured", "ephemeral": true, "udp": true, "accept-routes": true, "exit-node": "configured-exit-node", "exit-node-allow-lan-access": false],
        ["name": "ShadowQUIC Demo", "type": "shadowquic", "server": "shadowquic.example", "port": 443, "username": "configured-user", "password": "configured-secret", "sni": "edge.example", "alpn": ["h3"], "quic-versions": ["v1"], "udp-over-stream": true, "zero-rtt": true, "keep-alive-interval": 10_000, "congestion-controller": "bbr", "up": "100 Mbps", "down": "100 Mbps", "cwnd": 32, "bbr-profile": "standard", "recv-window-conn": 8_388_608, "recv-window": 16_777_216, "disable-mtu-discovery": false, "max-datagram-frame-size": 1400, "max-open-streams": 1024],
        ["name": "ZeroTier Demo", "type": "zerotier", "network": "0123456789abcdef", "state-dir": "Configured", "planet": "Configured", "mtu": 2800, "physical-mtu": 1500, "udp": true, "remote-dns-resolve": true, "dns": ["1.1.1.1"], "low-bandwidth": false, "encrypted-hello": true, "primary-port": 9993, "secondary-port": 9994, "tcp-fallback-mode": "auto", "tcp-fallback-relay": "relay.example", "remote-trace-target": "trace.example", "remote-trace-level": 1, "ip-stack": ["mode": "auto", "congestion-controller": "cubic"], "orbit": [["world": "configured-world", "seed": "configured-seed"]]],
        ["name": "EasyTier Demo", "type": "easytier", "network-name": "office-mesh", "network-secret": "configured-secret", "hostname": "clash-demo", "ipv4": "10.144.144.2/24", "dhcp": false, "peers": ["tcp://peer.example:11010"], "listeners": ["tcp://0.0.0.0:11010"], "instance-name": "clash", "state-dir": "Configured", "udp": true, "accept-dns": true, "enable-encryption": true, "encryption-algorithm": "aes-gcm", "latency-first": false, "mtu": 1380, "local-private-key": "configured-secret", "local-public-key": "configured-public"],
        ["name": "SNTP Eclipse Demo", "type": "sntp-eclipse", "server": "eclipse.example", "port": 443, "mode": "sntp-eclipse-v3-native-1", "uuid": "configured-identity", "server-public-key": "configured-public-key", "udp": true],
    ]

    private static func protocolRows(
        for typeID: String,
        mapping: [String: Any]
    ) -> [ProxyProtocolDetailRow] {
        var rows: [ProxyProtocolDetailRow] = []
        switch typeID {
        case "ss":
            appendString(&rows, "Cipher", "cipher", mapping)
            appendString(&rows, "Plugin", "plugin", mapping)
            appendNestedString(&rows, "Plugin Mode", parent: "plugin-opts", key: "mode", mapping)
            appendNestedPrivateString(&rows, "Plugin Host", parent: "plugin-opts", key: "host", mapping)
            appendNestedString(&rows, "Plugin Path", parent: "plugin-opts", key: "path", mapping)
            appendNestedBool(&rows, "Plugin TLS", parent: "plugin-opts", key: "tls", mapping)
            appendBool(&rows, "UDP", "udp", mapping)
            appendBool(&rows, "UDP over TCP", "udp-over-tcp", mapping)
            appendNumber(&rows, "UDP over TCP Version", "udp-over-tcp-version", mapping)
            appendString(&rows, "Client Fingerprint", "client-fingerprint", mapping)
        case "ssr":
            appendString(&rows, "Cipher", "cipher", mapping)
            appendString(&rows, "SSR Protocol", "protocol", mapping)
            appendConfigured(&rows, "Protocol Parameter", keys: ["protocol-param"], mapping)
            appendString(&rows, "Obfuscation", "obfs", mapping)
            appendPrivateString(&rows, "Obfuscation Host", "obfs-param", mapping)
            appendBool(&rows, "UDP", "udp", mapping)
        case "socks5":
            appendBool(&rows, "TLS", "tls", mapping)
            appendBool(&rows, "UDP Relay", "udp", mapping)
        case "http":
            appendBool(&rows, "TLS", "tls", mapping)
            appendCount(&rows, "Custom Headers", "headers", mapping)
        case "vmess":
            appendNumber(&rows, "Alter ID", "alterId", mapping)
            appendString(&rows, "Cipher", "cipher", mapping)
            appendString(&rows, "Transport", "network", mapping)
            appendString(&rows, "Packet Encoding", "packet-encoding", mapping)
            appendBool(&rows, "TLS", "tls", mapping)
            appendBool(&rows, "UDP", "udp", mapping)
            appendBool(&rows, "XUDP", "xudp", mapping)
            appendBool(&rows, "Global Padding", "global-padding", mapping)
            appendBool(&rows, "Authenticated Length", "authenticated-length", mapping)
            appendNestedString(&rows, "WebSocket Path", parent: "ws-opts", key: "path", mapping)
            appendNestedNumber(&rows, "Early Data", parent: "ws-opts", key: "max-early-data", mapping, suffix: " bytes")
            appendNestedString(&rows, "Early Data Header", parent: "ws-opts", key: "early-data-header-name", mapping)
        case "vless":
            appendString(&rows, "Flow", "flow", mapping)
            appendString(&rows, "Encryption", "encryption", mapping)
            appendString(&rows, "Transport", "network", mapping)
            appendString(&rows, "Packet Encoding", "packet-encoding", mapping)
            appendBool(&rows, "TLS", "tls", mapping)
            appendBool(&rows, "UDP", "udp", mapping)
            appendBool(&rows, "XUDP", "xudp", mapping)
            appendNestedString(&rows, "XHTTP Mode", parent: "xhttp-opts", key: "mode", mapping)
            appendNestedPrivateString(&rows, "XHTTP Host", parent: "xhttp-opts", key: "host", mapping)
            appendNestedString(&rows, "XHTTP Path", parent: "xhttp-opts", key: "path", mapping)
        case "snell":
            appendNumber(&rows, "Version", "version", mapping)
            appendBool(&rows, "UDP", "udp", mapping)
            appendBool(&rows, "Connection Reuse", "reuse", mapping)
            appendNestedString(&rows, "Obfuscation", parent: "obfs-opts", key: "mode", mapping)
            appendNestedPrivateString(&rows, "Obfuscation Host", parent: "obfs-opts", key: "host", mapping)
            appendNestedNumber(&rows, "Obfuscation Version", parent: "obfs-opts", key: "version", mapping)
        case "trojan":
            appendString(&rows, "Transport", "network", mapping)
            appendBool(&rows, "UDP", "udp", mapping)
            appendList(&rows, "ALPN", "alpn", mapping)
            appendNestedConfigured(&rows, "gRPC Service", parent: "grpc-opts", keys: ["grpc-service-name"], mapping)
            appendNestedNumber(&rows, "gRPC Ping", parent: "grpc-opts", key: "ping-interval", mapping, suffix: " s")
            appendNestedNumber(&rows, "gRPC Connections", parent: "grpc-opts", key: "max-connections", mapping)
        case "hysteria":
            appendString(&rows, "Protocol", "protocol", mapping)
            appendString(&rows, "Upload Limit", "up", mapping)
            appendString(&rows, "Download Limit", "down", mapping)
            appendConfigured(&rows, "Obfuscation", keys: ["obfs", "obfs-protocol"], mapping)
            appendBool(&rows, "Fast Open", "fast-open", mapping)
            appendNumber(&rows, "Connection Receive Window", "recv-window-conn", mapping)
            appendNumber(&rows, "Receive Window", "recv-window", mapping)
            appendBool(&rows, "MTU Discovery", "disable-mtu-discovery", mapping, inverted: true)
            appendNumber(&rows, "Port Hop Interval", "hop-interval", mapping, suffix: " s")
        case "hysteria2":
            appendConfigured(&rows, "Port Hopping", keys: ["ports"], mapping)
            appendString(&rows, "Hop Interval", "hop-interval", mapping)
            appendString(&rows, "Upload Limit", "up", mapping)
            appendString(&rows, "Download Limit", "down", mapping)
            appendString(&rows, "Obfuscation", "obfs", mapping)
            appendNumber(&rows, "Obfuscation Packet Minimum", "obfs-min-packet-size", mapping, suffix: " bytes")
            appendNumber(&rows, "Obfuscation Packet Maximum", "obfs-max-packet-size", mapping, suffix: " bytes")
            appendNumber(&rows, "Congestion Window", "cwnd", mapping)
            appendString(&rows, "BBR Profile", "bbr-profile", mapping)
            appendNumber(&rows, "UDP MTU", "udp-mtu", mapping)
        case "wireguard":
            appendNumber(&rows, "Peers", value: arrayCount(mapping["peers"]))
            appendPrivateString(&rows, "IPv4 Address", "ip", mapping)
            appendPrivateString(&rows, "IPv6 Address", "ipv6", mapping)
            appendNumber(&rows, "MTU", "mtu", mapping)
            appendNumber(&rows, "Workers", "workers", mapping)
            appendBool(&rows, "UDP", "udp", mapping)
            appendNumber(&rows, "Persistent Keepalive", "persistent-keepalive", mapping, suffix: " s")
            appendBool(&rows, "Remote DNS", "remote-dns-resolve", mapping)
            appendList(&rows, "DNS Servers", "dns", mapping, privateValues: true)
            appendList(&rows, "Allowed IPs", "allowed-ips", mapping, privateValues: true)
        case "tuic":
            appendPrivateString(&rows, "Tunnel Address", "ip", mapping)
            appendNumber(&rows, "Heartbeat", "heartbeat-interval", mapping, suffix: " ms")
            appendString(&rows, "UDP Relay", "udp-relay-mode", mapping)
            appendString(&rows, "Congestion Control", "congestion-controller", mapping)
            appendBool(&rows, "Reduced RTT", "reduce-rtt", mapping)
            appendNumber(&rows, "Request Timeout", "request-timeout", mapping, suffix: " ms")
            appendNumber(&rows, "Maximum UDP Packet", "max-udp-relay-packet-size", mapping, suffix: " bytes")
            appendBool(&rows, "Fast Open", "fast-open", mapping)
            appendNumber(&rows, "Maximum Open Streams", "max-open-streams", mapping)
            appendBool(&rows, "UDP over Stream", "udp-over-stream", mapping)
            appendNumber(&rows, "UDP over Stream Version", "udp-over-stream-version", mapping)
        case "gost-relay":
            appendBool(&rows, "Forward Mode", "forward", mapping)
            appendBool(&rows, "TLS", "tls", mapping)
            appendBool(&rows, "UDP", "udp", mapping)
            appendBool(&rows, "Multiplexing", "mux", mapping)
        case "sntp-eclipse":
            appendString(&rows, "Mode", "mode", mapping)
            appendBool(&rows, "UDP", "udp", mapping)
        case "direct":
            rows.append(.init(label: "Behavior", value: "Connect directly"))
        case "dns":
            rows.append(.init(label: "Behavior", value: "Use DNS outbound"))
        case "reject":
            rows.append(.init(label: "Behavior", value: "Reject traffic"))
        case "rematch":
            appendConfigured(&rows, "Rule Target", keys: ["target-rematch-name"], mapping)
            appendConfigured(&rows, "Sub-rule Target", keys: ["target-sub-rule"], mapping)
        case "ssh":
            appendList(&rows, "Host Key Algorithms", "host-key-algorithms", mapping)
            appendConfigured(&rows, "Host Key Pinning", keys: ["host-key"], mapping)
        case "mieru":
            appendString(&rows, "Transport", "transport", mapping)
            appendString(&rows, "Multiplexing", "multiplexing", mapping)
            appendString(&rows, "Handshake", "handshake-mode", mapping)
            appendString(&rows, "Traffic Pattern", "traffic-pattern", mapping)
            appendBool(&rows, "UDP", "udp", mapping)
        case "anytls":
            appendBool(&rows, "UDP", "udp", mapping)
            appendList(&rows, "ALPN", "alpn", mapping)
            appendNumber(&rows, "Idle Check", "idle-session-check-interval", mapping, suffix: " s")
            appendNumber(&rows, "Idle Timeout", "idle-session-timeout", mapping, suffix: " s")
            appendNumber(&rows, "Minimum Idle Sessions", "min-idle-session", mapping)
        case "sudoku":
            appendString(&rows, "AEAD", "aead-method", mapping)
            appendString(&rows, "Table", "table-type", mapping)
            appendRange(&rows, "Padding", lowerKey: "padding-min", upperKey: "padding-max", mapping: mapping)
            appendBool(&rows, "Pure Downlink", "enable-pure-downlink", mapping)
            appendBool(&rows, "HTTP Mask", "http-mask", mapping)
            appendString(&rows, "HTTP Mask Mode", "http-mask-mode", mapping)
            appendBool(&rows, "HTTP Mask TLS", "http-mask-tls", mapping)
            appendPrivateString(&rows, "HTTP Mask Host", "http-mask-host", mapping)
            appendString(&rows, "Path Root", "path-root", mapping)
            appendString(&rows, "HTTP Multiplexing", "http-mask-multiplex", mapping)
        case "masque":
            appendString(&rows, "Network", "network", mapping)
            appendPrivateString(&rows, "IPv4 Address", "ip", mapping)
            appendPrivateString(&rows, "IPv6 Address", "ipv6", mapping)
            appendString(&rows, "URI", "uri", mapping)
            appendNumber(&rows, "MTU", "mtu", mapping)
            appendBool(&rows, "UDP", "udp", mapping)
            appendNumber(&rows, "Handshake Timeout", "handshake-timeout", mapping, suffix: " s")
            appendString(&rows, "Congestion Control", "congestion-controller", mapping)
            appendNumber(&rows, "Congestion Window", "cwnd", mapping)
            appendBool(&rows, "Remote DNS", "remote-dns-resolve", mapping)
            appendList(&rows, "DNS Servers", "dns", mapping, privateValues: true)
        case "trusttunnel":
            appendBool(&rows, "UDP", "udp", mapping)
            appendBool(&rows, "Health Check", "health-check", mapping)
            appendBool(&rows, "QUIC", "quic", mapping)
            appendString(&rows, "Congestion Control", "congestion-controller", mapping)
            appendNumber(&rows, "Congestion Window", "cwnd", mapping)
            appendNumber(&rows, "Maximum Connections", "max-connections", mapping)
            appendRange(&rows, "Streams", lowerKey: "min-streams", upperKey: "max-streams", mapping: mapping)
        case "openvpn":
            appendString(&rows, "Transport", "proto", mapping)
            appendString(&rows, "Device", "dev", mapping)
            appendString(&rows, "Cipher", "cipher", mapping)
            appendString(&rows, "Authentication Digest", "auth", mapping)
            appendNumber(&rows, "Ping", "ping", mapping, suffix: " s")
            appendNumber(&rows, "Restart After", "ping-restart", mapping, suffix: " s")
            appendNumber(&rows, "Handshake Timeout", "handshake-timeout", mapping, suffix: " s")
            appendNumber(&rows, "MTU", "mtu", mapping)
            appendBool(&rows, "UDP", "udp", mapping)
            appendBool(&rows, "Remote DNS", "remote-dns-resolve", mapping)
            appendList(&rows, "DNS Servers", "dns", mapping, privateValues: true)
        case "tailscale":
            appendPrivateString(&rows, "Hostname", "hostname", mapping)
            appendPrivateString(&rows, "Control Server", "control-url", mapping)
            appendConfigured(&rows, "State Storage", keys: ["state-dir"], mapping)
            appendBool(&rows, "Ephemeral Node", "ephemeral", mapping)
            appendBool(&rows, "UDP", "udp", mapping)
            appendBool(&rows, "Accept Routes", "accept-routes", mapping)
            appendConfigured(&rows, "Exit Node", keys: ["exit-node"], mapping)
            appendBool(&rows, "Exit Node LAN Access", "exit-node-allow-lan-access", mapping)
        case "zerotier":
             
             
             
             
            appendPrivateString(&rows, "Network", "network", mapping)
            appendConfigured(&rows, "Planet", keys: ["planet"], mapping)
            appendConfigured(&rows, "State Storage", keys: ["state-dir"], mapping)
            appendNumber(&rows, "MTU", "mtu", mapping)
            appendNumber(&rows, "Physical MTU", "physical-mtu", mapping)
            appendNumber(&rows, "Primary Port", "primary-port", mapping)
            appendNumber(&rows, "Secondary Port", "secondary-port", mapping)
            appendString(&rows, "TCP Fallback", "tcp-fallback-mode", mapping)
            appendPrivateString(&rows, "TCP Fallback Relay", "tcp-fallback-relay", mapping)
             
             
            appendNestedString(
                &rows,
                "Congestion Control",
                parent: "ip-stack",
                key: "congestion-controller",
                mapping
            )
            appendCount(&rows, "Orbit Moons", "orbit", mapping)
            appendBool(&rows, "UDP", "udp", mapping)
            appendBool(&rows, "Remote DNS Resolve", "remote-dns-resolve", mapping)
            appendList(&rows, "DNS", "dns", mapping)
            appendBool(&rows, "Low Bandwidth", "low-bandwidth", mapping)
            appendBool(&rows, "Encrypted Hello", "encrypted-hello", mapping)
            appendPrivateString(&rows, "Remote Trace Target", "remote-trace-target", mapping)
            appendNumber(&rows, "Remote Trace Level", "remote-trace-level", mapping)
        case "easytier":
             
             
             
             
            appendPrivateString(&rows, "Network", "network-name", mapping)
            appendConfigured(&rows, "Network Secret", keys: ["network-secret"], mapping)
            appendPrivateString(&rows, "Hostname", "hostname", mapping)
            appendPrivateString(&rows, "Virtual IPv4", "ipv4", mapping)
            appendBool(&rows, "DHCP", "dhcp", mapping)
            appendCount(&rows, "Peers", "peers", mapping)
            appendCount(&rows, "Listeners", "listeners", mapping)
            appendConfigured(&rows, "State Storage", keys: ["state-dir"], mapping)
            appendBool(&rows, "UDP", "udp", mapping)
            appendBool(&rows, "Encryption", "enable-encryption", mapping)
            appendString(&rows, "Encryption Algorithm", "encryption-algorithm", mapping)
            appendNumber(&rows, "MTU", "mtu", mapping)
            appendConfigured(&rows, "Key Pair", keys: ["local-private-key", "local-public-key"], mapping)
        default:
            break
        }
        return rows
    }

    private static func connectionRows(_ mapping: [String: Any]) -> [ProxyProtocolDetailRow] {
        var rows: [ProxyProtocolDetailRow] = []
        appendPrivateString(&rows, "Server", "server", mapping)
        appendPrivateNumber(&rows, "Port", "port", mapping)
        appendPrivateString(&rows, "Ports", "ports", mapping)
        appendPrivateString(&rows, "Port Range", "port-range", mapping)
        return rows
    }

    private static func authenticationRows(_ mapping: [String: Any]) -> [ProxyProtocolDetailRow] {
        var rows: [ProxyProtocolDetailRow] = []
        appendPrivateString(&rows, "Username", "username", mapping)
        appendSecret(&rows, "Password", "password", mapping)
        appendSecret(&rows, "Identity", "uuid", mapping)
        appendSecret(&rows, "Token", "token", mapping)
        appendSecret(&rows, "Authentication", "auth", mapping)
        appendSecret(&rows, "Authentication String", "auth-str", mapping)
        appendSecret(&rows, "Pre-shared Key", "psk", mapping)
        appendSecret(&rows, "Encryption Key", "key", mapping)
        appendSecret(&rows, "Auth Key", "auth-key", mapping)
        appendSecret(&rows, "Private Key", "private-key", mapping)
        appendSecret(&rows, "Private Key Passphrase", "private-key-passphrase", mapping)
        appendSecret(&rows, "Public Key", "public-key", mapping)
        appendSecret(&rows, "Server Public Key", "server-public-key", mapping)
        appendSecret(&rows, "Peer Pre-shared Key", "pre-shared-key", mapping)
        appendConfigured(&rows, "Certificate Authority", keys: ["ca"], mapping)
        appendConfigured(&rows, "Client Certificate", keys: ["cert", "certificate"], mapping)
        appendConfigured(&rows, "TLS Crypt", keys: ["tls-crypt"], mapping)
        return rows
    }

    private static func securityRows(_ mapping: [String: Any]) -> [ProxyProtocolDetailRow] {
        var rows: [ProxyProtocolDetailRow] = []
        appendPrivateString(&rows, "TLS Name", "sni", mapping)
        if mapping["sni"] == nil {
            appendPrivateString(&rows, "TLS Name", "servername", mapping)
        }
        appendString(&rows, "Client Fingerprint", "client-fingerprint", mapping)
        appendConfigured(&rows, "Certificate Fingerprint", keys: ["fingerprint"], mapping)
        appendList(&rows, "ALPN", "alpn", mapping)
        if mapping["skip-cert-verify"] != nil {
            appendBool(&rows, "Certificate Verification", "skip-cert-verify", mapping, inverted: true)
        }
        appendConfigured(&rows, "ECH", keys: ["ech-opts"], mapping)
        appendConfigured(&rows, "Reality", keys: ["reality-opts"], mapping)
        return rows
    }

    private static func transportRows(_ mapping: [String: Any]) -> [ProxyProtocolDetailRow] {
        var rows: [ProxyProtocolDetailRow] = []
        if let smux = mapping["smux"] as? [String: Any], boolValue(smux["enabled"]) == true {
            rows.append(.init(label: "Multiplexing", value: "On", kind: .toggle))
            appendString(&rows, "Mux Protocol", "protocol", smux)
            appendRange(&rows, "Mux Streams", lowerKey: "min-streams", upperKey: "max-streams", mapping: smux)
        }
        appendBool(&rows, "TCP Fast Open", "tfo", mapping)
        appendBool(&rows, "Multipath TCP", "mptcp", mapping)
        appendString(&rows, "IP Preference", "ip-version", mapping)
        return rows
    }

    private static func dialerRows(_ mapping: [String: Any]) -> [ProxyProtocolDetailRow] {
        var rows: [ProxyProtocolDetailRow] = []
        appendPrivateString(&rows, "Proxy Chain", "dialer-proxy", mapping)
        appendPrivateString(&rows, "Bound Interface", "interface-name", mapping)
        appendNumber(&rows, "Routing Mark", "routing-mark", mapping)
        return rows
    }

    private static func role(for typeID: String) -> String {
        switch typeID {
        case "direct", "dns", "reject", "rematch": return "Built-in outbound"
        case "wireguard", "masque", "openvpn", "tailscale": return "Tunnel outbound"
        default: return "Proxy outbound"
        }
    }

    private static func sectionTitle(for typeID: String) -> String {
        switch typeID {
        case "direct", "dns", "reject", "rematch": return "Behavior"
        case "wireguard", "masque", "openvpn", "tailscale", "zerotier", "easytier":
            return "Tunnel"
        default: return "Protocol"
        }
    }

    private static func normalize(_ value: String) -> String {
        value.trimmingCharacters(in: .whitespacesAndNewlines)
            .lowercased()
            .replacingOccurrences(of: "-", with: "")
            .replacingOccurrences(of: "_", with: "")
            .replacingOccurrences(of: " ", with: "")
    }

    private static func hasValue(_ value: Any?) -> Bool {
        switch value {
        case nil: return false
        case let string as String: return !string.isEmpty
        case let values as [Any]: return !values.isEmpty
        case let values as [String: Any]: return !values.isEmpty
        default: return true
        }
    }

    private static func appendConfigured(
        _ rows: inout [ProxyProtocolDetailRow],
        _ label: String,
        keys: [String],
        _ mapping: [String: Any]
    ) {
        guard let key = keys.first(where: { hasValue(mapping[$0]) }) else { return }
         
         
        rows.append(.init(label: label, value: "Configured", key: key))
    }

    private static func appendNestedConfigured(
        _ rows: inout [ProxyProtocolDetailRow],
        _ label: String,
        parent: String,
        keys: [String],
        _ mapping: [String: Any]
    ) {
        guard let nested = mapping[parent] as? [String: Any],
              keys.contains(where: { hasValue(nested[$0]) }) else { return }
        rows.append(.init(label: label, value: "Configured", key: parent))
    }

    private static func appendString(
        _ rows: inout [ProxyProtocolDetailRow],
        _ label: String,
        _ key: String,
        _ mapping: [String: Any]
    ) {
        guard let value = mapping[key] as? String, !value.isEmpty else { return }
        rows.append(.init(label: label, value: value))
    }

    private static func appendPrivateString(
        _ rows: inout [ProxyProtocolDetailRow],
        _ label: String,
        _ key: String,
        _ mapping: [String: Any]
    ) {
        guard let value = mapping[key] as? String, !value.isEmpty else { return }
        rows.append(.init(label: label, value: value, kind: .privateText, key: key))
    }

    private static func appendNestedString(
        _ rows: inout [ProxyProtocolDetailRow],
        _ label: String,
        parent: String,
        key: String,
        _ mapping: [String: Any]
    ) {
        guard let nested = mapping[parent] as? [String: Any] else { return }
        appendString(&rows, label, key, nested)
    }

    private static func appendNestedPrivateString(
        _ rows: inout [ProxyProtocolDetailRow],
        _ label: String,
        parent: String,
        key: String,
        _ mapping: [String: Any]
    ) {
        guard let nested = mapping[parent] as? [String: Any] else { return }
        appendPrivateString(&rows, label, key, nested)
    }

    private static func appendSecret(
        _ rows: inout [ProxyProtocolDetailRow],
        _ label: String,
        _ key: String,
        _ mapping: [String: Any]
    ) {
        guard hasValue(mapping[key]) else { return }
        rows.append(.init(label: label, value: "••••••••••••", kind: .secret, key: key))
    }

     
     
     
    private static func numberText(_ raw: Any?) -> String? {
        if let number = raw as? NSNumber { return "\(number)" }
        guard let text = (raw as? String)?.trimmingCharacters(in: .whitespaces),
              !text.isEmpty, Double(text) != nil else { return nil }
        return text
    }

     
    private static func boolValue(_ raw: Any?) -> Bool? {
        if let value = raw as? Bool { return value }
        switch (raw as? String)?.trimmingCharacters(in: .whitespaces).lowercased() {
        case "true", "1": return true
        case "false", "0": return false
        default: return nil
        }
    }

    private static func appendBool(
        _ rows: inout [ProxyProtocolDetailRow],
        _ label: String,
        _ key: String,
        _ mapping: [String: Any],
        inverted: Bool = false
    ) {
        guard let value = boolValue(mapping[key]) else { return }
        let effective = inverted ? !value : value
        rows.append(.init(label: label, value: effective ? "On" : "Off", kind: .toggle))
    }

    private static func appendNestedBool(
        _ rows: inout [ProxyProtocolDetailRow],
        _ label: String,
        parent: String,
        key: String,
        _ mapping: [String: Any]
    ) {
        guard let nested = mapping[parent] as? [String: Any] else { return }
        appendBool(&rows, label, key, nested)
    }

    private static func appendNumber(
        _ rows: inout [ProxyProtocolDetailRow],
        _ label: String,
        _ key: String,
        _ mapping: [String: Any],
        suffix: String = ""
    ) {
        guard let number = numberText(mapping[key]) else { return }
        rows.append(.init(label: label, value: "\(number)\(suffix)"))
    }

    private static func appendPrivateNumber(
        _ rows: inout [ProxyProtocolDetailRow],
        _ label: String,
        _ key: String,
        _ mapping: [String: Any]
    ) {
        guard let number = numberText(mapping[key]) else { return }
        rows.append(.init(label: label, value: number, kind: .privateText))
    }

    private static func appendNestedNumber(
        _ rows: inout [ProxyProtocolDetailRow],
        _ label: String,
        parent: String,
        key: String,
        _ mapping: [String: Any],
        suffix: String = ""
    ) {
        guard let nested = mapping[parent] as? [String: Any] else { return }
        appendNumber(&rows, label, key, nested, suffix: suffix)
    }

    private static func appendNumber(
        _ rows: inout [ProxyProtocolDetailRow],
        _ label: String,
        value: Int?
    ) {
        guard let value else { return }
        rows.append(.init(label: label, value: "\(value)"))
    }

    private static func appendList(
        _ rows: inout [ProxyProtocolDetailRow],
        _ label: String,
        _ key: String,
        _ mapping: [String: Any],
        privateValues: Bool = false
    ) {
        guard let values = mapping[key] as? [String], !values.isEmpty else { return }
        rows.append(.init(
            label: label,
            value: values.joined(separator: ", "),
            kind: privateValues ? .privateText : .text
        ))
    }

    private static func appendCount(
        _ rows: inout [ProxyProtocolDetailRow],
        _ label: String,
        _ key: String,
        _ mapping: [String: Any]
    ) {
        let count: Int?
        if let values = mapping[key] as? [String: Any] {
            count = values.count
        } else if let values = mapping[key] as? [String: String] {
            count = values.count
        } else if let values = mapping[key] as? [Any] {
            count = values.count
        } else {
            count = nil
        }
        guard let count, count > 0 else { return }
        rows.append(.init(label: label, value: "\(count) configured"))
    }

    private static func appendRange(
        _ rows: inout [ProxyProtocolDetailRow],
        _ label: String,
        lowerKey: String,
        upperKey: String,
        mapping: [String: Any]
    ) {
        let lower = numberText(mapping[lowerKey])
        let upper = numberText(mapping[upperKey])
        guard lower != nil || upper != nil else { return }
        let value: String
        if let lower, let upper {
            value = "\(lower)–\(upper)"
        } else if let lower {
            value = "From \(lower)"
        } else {
            value = "Up to \(upper!)"
        }
        rows.append(.init(label: label, value: value))
    }

    private static func arrayCount(_ value: Any?) -> Int? {
        guard let value = value as? [Any], !value.isEmpty else { return nil }
        return value.count
    }
}

struct ProxyEditorSchemaField: Decodable, Identifiable {
    let goName: String
    let key: String
    let goType: String
    let required: Bool
    let nested: [ProxyEditorSchemaField]?

    var id: String { key }
    var children: [ProxyEditorSchemaField] { nested ?? [] }

     
     
     
     
    var editorControlKind: ProxyEditorControlKind {
        if goType == "*bool" { return .optionalBool }
        let valueType = String(goType.trimmingPrefix("*"))
        if valueType == "bool" { return .bool }
        if valueType == "[]string" { return .stringList }
        if !children.isEmpty && !valueType.hasPrefix("[]") { return .nestedObject }
        if valueType.hasPrefix("map[") || valueType.hasPrefix("[]") { return .json }
        if Self.secretKeys.contains(key.lowercased()) { return .secret }
        if Self.isNumeric(valueType) { return .number }
        return .text
    }

    init?(mapping: [String: Any]) {
        guard let goName = mapping["goName"] as? String,
              let key = mapping["key"] as? String,
              let goType = mapping["goType"] as? String,
              let required = mapping["required"] as? Bool else { return nil }
        self.goName = goName
        self.key = key
        self.goType = goType
        self.required = required
        if let rawChildren = mapping["nested"] as? [Any] {
            let children = rawChildren.compactMap { $0 as? [String: Any] }
            guard children.count == rawChildren.count else { return nil }
            let decoded = children.compactMap(Self.init(mapping:))
            guard decoded.count == children.count else { return nil }
            nested = decoded
        } else {
            nested = nil
        }
    }

    private static func isNumeric(_ value: String) -> Bool {
        value.hasPrefix("int") || value.hasPrefix("uint") || value.hasPrefix("float")
    }

    private static let secretKeys: Set<String> = [
        "auth", "auth-key", "identity-secret", "key", "local-private-key",
        "network-secret", "obfs-password", "password", "pre-shared-key",
        "private-key", "private-key-passphrase", "psk", "public-key", "secret",
        "tls-auth", "tls-crypt", "tls-crypt-v2", "token", "username", "uuid",
    ]
}

enum ProxyEditorControlKind: String, CaseIterable {
    case bool
    case optionalBool
    case nestedObject
    case json
    case stringList
    case secret
    case number
    case text
}

private extension String {
    func trimmingPrefix(_ prefix: Character) -> String {
        String(drop(while: { $0 == prefix }))
    }
}

enum ProxyProtocolEditorSchema {
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
    static let auditedCoreRevision = "d0bdea97292a333d745cc683e0bf80672efb3ce1"

    static let fieldsByType: [String: [ProxyEditorSchemaField]] = {
        guard let object = try? JSONSerialization.jsonObject(
            with: Data(normalizedEmbeddedJSON(rawJSON).utf8)
        ),
              let protocols = object as? [String: Any] else {
            assertionFailure("Bundled proxy protocol schema is not valid JSON")
            return [:]
        }
        var result: [String: [ProxyEditorSchemaField]] = [:]
        for (typeID, value) in protocols {
            guard let rawMappings = value as? [Any] else {
                assertionFailure("Bundled proxy protocol schema is malformed for \(typeID)")
                return [:]
            }
            let mappings = rawMappings.compactMap { $0 as? [String: Any] }
            guard mappings.count == rawMappings.count else {
                assertionFailure("Bundled proxy protocol schema is malformed for \(typeID)")
                return [:]
            }
            let fields = mappings.compactMap(ProxyEditorSchemaField.init(mapping:))
            guard fields.count == mappings.count else {
                assertionFailure("Bundled proxy protocol schema is incomplete for \(typeID)")
                return [:]
            }
            result[typeID] = fields
        }
         
         
         
         
         
         
         
         
         
         
         
         
         
         
         
         
        assert(result.count == 29, "Bundled proxy protocol schema must cover every parser type")
        assert(
            Set(ProxyProtocolCatalog.coreTypeIDs) == Set(result.keys),
            """
            The proxy type catalog and the bundled schema must name the same \
            types: anything the core can parse is a type the editor offers to \
            create. Missing here: \
            \(Set(result.keys).subtracting(ProxyProtocolCatalog.coreTypeIDs).sorted())
            """
        )
         
         
         
         
         
         
         
         
         
        result["ss"] = result["ss"].map {
            augmentNestedChildren($0, key: "plugin-opts", children: pluginOptionFields)
        }
        result["snell"] = result["snell"].map {
            augmentNestedChildren($0, key: "obfs-opts", children: snellObfsOptionFields)
        }
        return result
    }()

    private static let pluginOptionFields: [[String: Any]] = [
        ["goName": "Mode", "key": "mode", "goType": "string", "required": false],
        ["goName": "Host", "key": "host", "goType": "string", "required": false],
        ["goName": "Path", "key": "path", "goType": "string", "required": false],
        ["goName": "TLS", "key": "tls", "goType": "bool", "required": false],
        ["goName": "Password", "key": "password", "goType": "string", "required": false],
        ["goName": "Version", "key": "version", "goType": "int", "required": false],
        ["goName": "Mux", "key": "mux", "goType": "bool", "required": false],
        ["goName": "Fingerprint", "key": "fingerprint", "goType": "string", "required": false],
        ["goName": "SkipCertVerify", "key": "skip-cert-verify", "goType": "bool", "required": false],
         
         
         
         
         
         
        ["goName": "VersionHint", "key": "version-hint", "goType": "string", "required": false],
        ["goName": "Username", "key": "username", "goType": "string", "required": false],
        ["goName": "Certificate", "key": "certificate", "goType": "string", "required": false],
        ["goName": "PrivateKey", "key": "private-key", "goType": "string", "required": false],
        ["goName": "NameCertVerify", "key": "name-cert-verify", "goType": "string", "required": false],
    ]

    private static let snellObfsOptionFields: [[String: Any]] = [
        ["goName": "Mode", "key": "mode", "goType": "string", "required": false],
        ["goName": "Host", "key": "host", "goType": "string", "required": false],
        ["goName": "Password", "key": "password", "goType": "string", "required": false],
        ["goName": "Version", "key": "version", "goType": "int", "required": false],
         
         
         
        ["goName": "VersionHint", "key": "version-hint", "goType": "string", "required": false],
        ["goName": "Username", "key": "username", "goType": "string", "required": false],
         
         
         
        ["goName": "Certificate", "key": "certificate", "goType": "string", "required": false],
        ["goName": "PrivateKey", "key": "private-key", "goType": "string", "required": false],
        ["goName": "NameCertVerify", "key": "name-cert-verify", "goType": "string", "required": false],
    ]

     
     
     
     
    private static func augmentNestedChildren(
        _ fields: [ProxyEditorSchemaField],
        key: String,
        children: [[String: Any]]
    ) -> [ProxyEditorSchemaField] {
        fields.map { field in
            guard field.key == key, field.nested == nil,
                  let augmented = ProxyEditorSchemaField(mapping: [
                      "goName": field.goName,
                      "key": field.key,
                      "goType": field.goType,
                      "required": field.required,
                      "nested": children,
                  ]) else { return field }
            return augmented
        }
    }

     
     
     
    private static let globalFields: [ProxyEditorSchemaField] = {
        let json = #"""[{"goName":"SMUX","key":"smux","goType":"SingMuxOption","required":false,"nested":[{"goName":"Enabled","key":"enabled","goType":"bool","required":false},{"goName":"Protocol","key":"protocol","goType":"string","required":false},{"goName":"MaxConnections","key":"max-connections","goType":"int","required":false},{"goName":"MinStreams","key":"min-streams","goType":"int","required":false},{"goName":"MaxStreams","key":"max-streams","goType":"int","required":false},{"goName":"Padding","key":"padding","goType":"bool","required":false},{"goName":"Statistic","key":"statistic","goType":"bool","required":false},{"goName":"OnlyTcp","key":"only-tcp","goType":"bool","required":false},{"goName":"BrutalOpts","key":"brutal-opts","goType":"BrutalOption","required":false,"nested":[{"goName":"Enabled","key":"enabled","goType":"bool","required":false},{"goName":"Up","key":"up","goType":"string","required":false},{"goName":"Down","key":"down","goType":"string","required":false}]}]}]"""#
        guard let object = try? JSONSerialization.jsonObject(
            with: Data(normalizedEmbeddedJSON(json).utf8)
        ),
              let mappings = object as? [[String: Any]] else {
            assertionFailure("Bundled global proxy schema is not valid JSON")
            return []
        }
        let fields = mappings.compactMap(ProxyEditorSchemaField.init(mapping:))
        assert(fields.count == mappings.count, "Bundled global proxy schema is incomplete")
        return fields
    }()

     
     
     
     
     
     
     
     
     
     
     
     
     
    private static let resolvedFieldsByType: [String: [ProxyEditorSchemaField]] =
        fieldsByType.mapValues { $0 + globalFields }

    private static let fieldIndexByType: [String: [String: ProxyEditorSchemaField]] =
        resolvedFieldsByType.mapValues { fields in
            Dictionary(
                fields.map { ($0.key, $0) },
                 
                 
                uniquingKeysWith: { first, _ in first }
            )
        }

    private static func canonicalTypeID(_ typeID: String) -> String {
        ProxyProtocolCatalog.specification(for: typeID)?.typeID
            ?? typeID.lowercased()
    }

    static func fields(for typeID: String) -> [ProxyEditorSchemaField] {
        resolvedFieldsByType[canonicalTypeID(typeID)] ?? []
    }

    static func field(_ key: String, typeID: String) -> ProxyEditorSchemaField? {
        fieldIndexByType[canonicalTypeID(typeID)]?[key]
    }

    static func supports(_ key: String, typeID: String) -> Bool {
        field(key, typeID: typeID) != nil
    }

     
     
     
    private static func normalizedEmbeddedJSON(_ value: String) -> String {
        guard value.hasPrefix("\"\""), value.hasSuffix("\"\"") else { return value }
        return String(value.dropFirst(2).dropLast(2))
    }

     
    static let rawJSON = #"""{"anytls":[{"goName":"TFO","goType":"bool","key":"tfo","required":false},{"goName":"MPTCP","goType":"bool","key":"mptcp","required":false},{"goName":"Interface","goType":"string","key":"interface-name","required":false},{"goName":"RoutingMark","goType":"int","key":"routing-mark","required":false},{"goName":"IPVersion","goType":"C.DNSPrefer","key":"ip-version","required":false},{"goName":"DialerProxy","goType":"string","key":"dialer-proxy","required":false},{"goName":"Name","goType":"string","key":"name","required":true},{"goName":"Server","goType":"string","key":"server","required":true},{"goName":"Port","goType":"int","key":"port","required":true},{"goName":"Password","goType":"string","key":"password","required":true},{"goName":"ALPN","goType":"[]string","key":"alpn","required":false},{"goName":"SNI","goType":"string","key":"sni","required":false},{"goName":"ECHOpts","goType":"ECHOptions","key":"ech-opts","nested":[{"goName":"Enable","goType":"bool","key":"enable","required":false},{"goName":"Config","goType":"string","key":"config","required":false},{"goName":"QueryServerName","goType":"string","key":"query-server-name","required":false}],"required":false},{"goName":"ShadowTLSOpts","goType":"ShadowTLSOptions","key":"shadow-tls-opts","nested":[{"goName":"Password","goType":"string","key":"password","required":false},{"goName":"Version","goType":"int","key":"version","required":false}],"required":false},{"goName":"RestlsOpts","goType":"RestlsOptions","key":"restls-opts","nested":[{"goName":"Password","goType":"string","key":"password","required":false},{"goName":"VersionHint","goType":"string","key":"version-hint","required":false},{"goName":"RestlsScript","goType":"string","key":"restls-script","required":false}],"required":false},{"goName":"JLSOpts","goType":"JLSOptions","key":"jls-opts","nested":[{"goName":"Username","goType":"string","key":"username","required":true},{"goName":"Password","goType":"string","key":"password","required":true}],"required":false},{"goName":"ClientFingerprint","goType":"string","key":"client-fingerprint","required":false},{"goName":"SkipCertVerify","goType":"bool","key":"skip-cert-verify","required":false},{"goName":"NameCertVerify","goType":"string","key":"name-cert-verify","required":false},{"goName":"Fingerprint","goType":"string","key":"fingerprint","required":false},{"goName":"Certificate","goType":"string","key":"certificate","required":false},{"goName":"PrivateKey","goType":"string","key":"private-key","required":false},{"goName":"UDP","goType":"bool","key":"udp","required":false},{"goName":"ClientMetadata","goType":"string","key":"client-metadata","required":false},{"goName":"IdleSessionCheckInterval","goType":"int","key":"idle-session-check-interval","required":false},{"goName":"IdleSessionTimeout","goType":"int","key":"idle-session-timeout","required":false},{"goName":"MinIdleSession","goType":"int","key":"min-idle-session","required":false},{"goName":"DisableReuse","goType":"bool","key":"disable-reuse","required":false}],"direct":[{"goName":"TFO","goType":"bool","key":"tfo","required":false},{"goName":"MPTCP","goType":"bool","key":"mptcp","required":false},{"goName":"Interface","goType":"string","key":"interface-name","required":false},{"goName":"RoutingMark","goType":"int","key":"routing-mark","required":false},{"goName":"IPVersion","goType":"C.DNSPrefer","key":"ip-version","required":false},{"goName":"DialerProxy","goType":"string","key":"dialer-proxy","required":false},{"goName":"Name","goType":"string","key":"name","required":true}],"dns":[{"goName":"TFO","goType":"bool","key":"tfo","required":false},{"goName":"MPTCP","goType":"bool","key":"mptcp","required":false},{"goName":"Interface","goType":"string","key":"interface-name","required":false},{"goName":"RoutingMark","goType":"int","key":"routing-mark","required":false},{"goName":"IPVersion","goType":"C.DNSPrefer","key":"ip-version","required":false},{"goName":"DialerProxy","goType":"string","key":"dialer-proxy","required":false},{"goName":"Name","goType":"string","key":"name","required":true}],"easytier":[{"goName":"TFO","goType":"bool","key":"tfo","required":false},{"goName":"MPTCP","goType":"bool","key":"mptcp","required":false},{"goName":"Interface","goType":"string","key":"interface-name","required":false},{"goName":"RoutingMark","goType":"int","key":"routing-mark","required":false},{"goName":"IPVersion","goType":"C.DNSPrefer","key":"ip-version","required":false},{"goName":"DialerProxy","goType":"string","key":"dialer-proxy","required":false},{"goName":"Name","goType":"string","key":"name","required":true},{"goName":"NetworkName","goType":"string","key":"network-name","required":false},{"goName":"NetworkSecret","goType":"string","key":"network-secret","required":false},{"goName":"Hostname","goType":"string","key":"hostname","required":false},{"goName":"IPv4","goType":"string","key":"ipv4","required":false},{"goName":"DHCP","goType":"bool","key":"dhcp","required":false},{"goName":"Peers","goType":"[]string","key":"peers","required":false},{"goName":"Listeners","goType":"[]string","key":"listeners","required":false},{"goName":"NoListener","goType":"*bool","key":"no-listener","required":false},{"goName":"MappedListeners","goType":"[]string","key":"mapped-listeners","required":false},{"goName":"ExitNodes","goType":"[]string","key":"exit-nodes","required":false},{"goName":"ProxyNetworks","goType":"[]string","key":"proxy-networks","required":false},{"goName":"InstanceName","goType":"string","key":"instance-name","required":false},{"goName":"StateDir","goType":"string","key":"state-dir","required":false},{"goName":"UDP","goType":"bool","key":"udp","required":false},{"goName":"AcceptDNS","goType":"*bool","key":"accept-dns","required":false},{"goName":"EnableExitNode","goType":"*bool","key":"enable-exit-node","required":false},{"goName":"EnableEncryption","goType":"*bool","key":"enable-encryption","required":false},{"goName":"EncryptionAlgorithm","goType":"string","key":"encryption-algorithm","required":false},{"goName":"PrivateMode","goType":"*bool","key":"private-mode","required":false},{"goName":"LatencyFirst","goType":"*bool","key":"latency-first","required":false},{"goName":"DisableP2P","goType":"*bool","key":"disable-p2p","required":false},{"goName":"EnableKCPProxy","goType":"*bool","key":"enable-kcp-proxy","required":false},{"goName":"DisableKCPInput","goType":"*bool","key":"disable-kcp-input","required":false},{"goName":"EnableQUICProxy","goType":"*bool","key":"enable-quic-proxy","required":false},{"goName":"DisableQUICInput","goType":"*bool","key":"disable-quic-input","required":false},{"goName":"MTU","goType":"int","key":"mtu","required":false},{"goName":"TLDDNSZone","goType":"string","key":"tld-dns-zone","required":false},{"goName":"SecureMode","goType":"*bool","key":"secure-mode","required":false},{"goName":"LocalPrivateKey","goType":"string","key":"local-private-key","required":false},{"goName":"LocalPublicKey","goType":"string","key":"local-public-key","required":false}],"gost-relay":[{"goName":"TFO","goType":"bool","key":"tfo","required":false},{"goName":"MPTCP","goType":"bool","key":"mptcp","required":false},{"goName":"Interface","goType":"string","key":"interface-name","required":false},{"goName":"RoutingMark","goType":"int","key":"routing-mark","required":false},{"goName":"IPVersion","goType":"C.DNSPrefer","key":"ip-version","required":false},{"goName":"DialerProxy","goType":"string","key":"dialer-proxy","required":false},{"goName":"Name","goType":"string","key":"name","required":true},{"goName":"Server","goType":"string","key":"server","required":true},{"goName":"Port","goType":"int","key":"port","required":true},{"goName":"Forward","goType":"bool","key":"forward","required":false},{"goName":"UDP","goType":"bool","key":"udp","required":false},{"goName":"TLS","goType":"bool","key":"tls","required":false},{"goName":"Mux","goType":"bool","key":"mux","required":false},{"goName":"SNI","goType":"string","key":"sni","required":false},{"goName":"Username","goType":"string","key":"username","required":false},{"goName":"Password","goType":"string","key":"password","required":false},{"goName":"SkipCertVerify","goType":"bool","key":"skip-cert-verify","required":false},{"goName":"NameCertVerify","goType":"string","key":"name-cert-verify","required":false},{"goName":"Fingerprint","goType":"string","key":"fingerprint","required":false},{"goName":"Certificate","goType":"string","key":"certificate","required":false},{"goName":"PrivateKey","goType":"string","key":"private-key","required":false},{"goName":"ClientFingerprint","goType":"string","key":"client-fingerprint","required":false}],"http":[{"goName":"TFO","goType":"bool","key":"tfo","required":false},{"goName":"MPTCP","goType":"bool","key":"mptcp","required":false},{"goName":"Interface","goType":"string","key":"interface-name","required":false},{"goName":"RoutingMark","goType":"int","key":"routing-mark","required":false},{"goName":"IPVersion","goType":"C.DNSPrefer","key":"ip-version","required":false},{"goName":"DialerProxy","goType":"string","key":"dialer-proxy","required":false},{"goName":"Name","goType":"string","key":"name","required":true},{"goName":"Server","goType":"string","key":"server","required":true},{"goName":"Port","goType":"int","key":"port","required":true},{"goName":"UserName","goType":"string","key":"username","required":false},{"goName":"Password","goType":"string","key":"password","required":false},{"goName":"TLS","goType":"bool","key":"tls","required":false},{"goName":"SNI","goType":"string","key":"sni","required":false},{"goName":"SkipCertVerify","goType":"bool","key":"skip-cert-verify","required":false},{"goName":"NameCertVerify","goType":"string","key":"name-cert-verify","required":false},{"goName":"Fingerprint","goType":"string","key":"fingerprint","required":false},{"goName":"Certificate","goType":"string","key":"certificate","required":false},{"goName":"PrivateKey","goType":"string","key":"private-key","required":false},{"goName":"Headers","goType":"map[string]string","key":"headers","required":false}],"hysteria":[{"goName":"TFO","goType":"bool","key":"tfo","required":false},{"goName":"MPTCP","goType":"bool","key":"mptcp","required":false},{"goName":"Interface","goType":"string","key":"interface-name","required":false},{"goName":"RoutingMark","goType":"int","key":"routing-mark","required":false},{"goName":"IPVersion","goType":"C.DNSPrefer","key":"ip-version","required":false},{"goName":"DialerProxy","goType":"string","key":"dialer-proxy","required":false},{"goName":"Name","goType":"string","key":"name","required":true},{"goName":"Server","goType":"string","key":"server","required":true},{"goName":"Port","goType":"int","key":"port","required":false},{"goName":"Ports","goType":"string","key":"ports","required":false},{"goName":"Protocol","goType":"string","key":"protocol","required":false},{"goName":"ObfsProtocol","goType":"string","key":"obfs-protocol","required":false},{"goName":"Up","goType":"string","key":"up","required":true},{"goName":"UpSpeed","goType":"int","key":"up-speed","required":false},{"goName":"Down","goType":"string","key":"down","required":true},{"goName":"DownSpeed","goType":"int","key":"down-speed","required":false},{"goName":"Auth","goType":"string","key":"auth","required":false},{"goName":"AuthString","goType":"string","key":"auth-str","required":false},{"goName":"Obfs","goType":"string","key":"obfs","required":false},{"goName":"SNI","goType":"string","key":"sni","required":false},{"goName":"ECHOpts","goType":"ECHOptions","key":"ech-opts","nested":[{"goName":"Enable","goType":"bool","key":"enable","required":false},{"goName":"Config","goType":"string","key":"config","required":false},{"goName":"QueryServerName","goType":"string","key":"query-server-name","required":false}],"required":false},{"goName":"SkipCertVerify","goType":"bool","key":"skip-cert-verify","required":false},{"goName":"NameCertVerify","goType":"string","key":"name-cert-verify","required":false},{"goName":"Fingerprint","goType":"string","key":"fingerprint","required":false},{"goName":"Certificate","goType":"string","key":"certificate","required":false},{"goName":"PrivateKey","goType":"string","key":"private-key","required":false},{"goName":"ALPN","goType":"[]string","key":"alpn","required":false},{"goName":"ReceiveWindowConn","goType":"int","key":"recv-window-conn","required":false},{"goName":"ReceiveWindow","goType":"int","key":"recv-window","required":false},{"goName":"DisableMTUDiscovery","goType":"bool","key":"disable-mtu-discovery","required":false},{"goName":"FastOpen","goType":"bool","key":"fast-open","required":false},{"goName":"HopInterval","goType":"int","key":"hop-interval","required":false}],"hysteria2":[{"goName":"TFO","goType":"bool","key":"tfo","required":false},{"goName":"MPTCP","goType":"bool","key":"mptcp","required":false},{"goName":"Interface","goType":"string","key":"interface-name","required":false},{"goName":"RoutingMark","goType":"int","key":"routing-mark","required":false},{"goName":"IPVersion","goType":"C.DNSPrefer","key":"ip-version","required":false},{"goName":"DialerProxy","goType":"string","key":"dialer-proxy","required":false},{"goName":"Name","goType":"string","key":"name","required":true},{"goName":"Server","goType":"string","key":"server","required":true},{"goName":"Port","goType":"int","key":"port","required":false},{"goName":"Ports","goType":"string","key":"ports","required":false},{"goName":"HopInterval","goType":"string","key":"hop-interval","required":false},{"goName":"Up","goType":"string","key":"up","required":false},{"goName":"Down","goType":"string","key":"down","required":false},{"goName":"Password","goType":"string","key":"password","required":false},{"goName":"Obfs","goType":"string","key":"obfs","required":false},{"goName":"ObfsPassword","goType":"string","key":"obfs-password","required":false},{"goName":"ObfsMinPacketSize","goType":"int","key":"obfs-min-packet-size","required":false},{"goName":"ObfsMaxPacketSize","goType":"int","key":"obfs-max-packet-size","required":false},{"goName":"SNI","goType":"string","key":"sni","required":false},{"goName":"ECHOpts","goType":"ECHOptions","key":"ech-opts","nested":[{"goName":"Enable","goType":"bool","key":"enable","required":false},{"goName":"Config","goType":"string","key":"config","required":false},{"goName":"QueryServerName","goType":"string","key":"query-server-name","required":false}],"required":false},{"goName":"SkipCertVerify","goType":"bool","key":"skip-cert-verify","required":false},{"goName":"NameCertVerify","goType":"string","key":"name-cert-verify","required":false},{"goName":"Fingerprint","goType":"string","key":"fingerprint","required":false},{"goName":"Certificate","goType":"string","key":"certificate","required":false},{"goName":"PrivateKey","goType":"string","key":"private-key","required":false},{"goName":"ALPN","goType":"[]string","key":"alpn","required":false},{"goName":"CWND","goType":"int","key":"cwnd","required":false},{"goName":"BBRProfile","goType":"string","key":"bbr-profile","required":false},{"goName":"UdpMTU","goType":"int","key":"udp-mtu","required":false},{"goName":"HandshakeTimeout","goType":"int","key":"handshake-timeout","required":false},{"goName":"RealmOpts","goType":"Hysteria2RealmOption","key":"realm-opts","nested":[{"goName":"Enable","goType":"bool","key":"enable","required":false},{"goName":"ServerURL","goType":"string","key":"server-url","required":false},{"goName":"Token","goType":"string","key":"token","required":false},{"goName":"RealmID","goType":"string","key":"realm-id","required":false},{"goName":"STUNServers","goType":"[]string","key":"stun-servers","required":false},{"goName":"SNI","goType":"string","key":"sni","required":false},{"goName":"SkipCertVerify","goType":"bool","key":"skip-cert-verify","required":false},{"goName":"NameCertVerify","goType":"string","key":"name-cert-verify","required":false},{"goName":"Fingerprint","goType":"string","key":"fingerprint","required":false},{"goName":"Certificate","goType":"string","key":"certificate","required":false},{"goName":"PrivateKey","goType":"string","key":"private-key","required":false},{"goName":"ALPN","goType":"[]string","key":"alpn","required":false}],"required":false},{"goName":"InitialStreamReceiveWindow","goType":"uint64","key":"initial-stream-receive-window","required":false},{"goName":"MaxStreamReceiveWindow","goType":"uint64","key":"max-stream-receive-window","required":false},{"goName":"InitialConnectionReceiveWindow","goType":"uint64","key":"initial-connection-receive-window","required":false},{"goName":"MaxConnectionReceiveWindow","goType":"uint64","key":"max-connection-receive-window","required":false}],"masque":[{"goName":"TFO","goType":"bool","key":"tfo","required":false},{"goName":"MPTCP","goType":"bool","key":"mptcp","required":false},{"goName":"Interface","goType":"string","key":"interface-name","required":false},{"goName":"RoutingMark","goType":"int","key":"routing-mark","required":false},{"goName":"IPVersion","goType":"C.DNSPrefer","key":"ip-version","required":false},{"goName":"DialerProxy","goType":"string","key":"dialer-proxy","required":false},{"goName":"Name","goType":"string","key":"name","required":true},{"goName":"Server","goType":"string","key":"server","required":true},{"goName":"Port","goType":"int","key":"port","required":true},{"goName":"PrivateKey","goType":"string","key":"private-key","required":true},{"goName":"PublicKey","goType":"string","key":"public-key","required":true},{"goName":"Ip","goType":"string","key":"ip","required":false},{"goName":"Ipv6","goType":"string","key":"ipv6","required":false},{"goName":"URI","goType":"string","key":"uri","required":false},{"goName":"SNI","goType":"string","key":"sni","required":false},{"goName":"MTU","goType":"int","key":"mtu","required":false},{"goName":"UDP","goType":"bool","key":"udp","required":false},{"goName":"HandshakeTimeout","goType":"int","key":"handshake-timeout","required":false},{"goName":"SkipCertVerify","goType":"bool","key":"skip-cert-verify","required":false},{"goName":"NameCertVerify","goType":"string","key":"name-cert-verify","required":false},{"goName":"Network","goType":"string","key":"network","required":false},{"goName":"CongestionController","goType":"string","key":"congestion-controller","required":false},{"goName":"CWND","goType":"int","key":"cwnd","required":false},{"goName":"BBRProfile","goType":"string","key":"bbr-profile","required":false},{"goName":"IPStack","goType":"IPStackOption","key":"ip-stack","nested":[{"goName":"Mode","goType":"string","key":"mode","required":false},{"goName":"CongestionController","goType":"string","key":"congestion-controller","required":false}],"required":false},{"goName":"RemoteDnsResolve","goType":"bool","key":"remote-dns-resolve","required":false},{"goName":"Dns","goType":"[]string","key":"dns","required":false}],"mieru":[{"goName":"TFO","goType":"bool","key":"tfo","required":false},{"goName":"MPTCP","goType":"bool","key":"mptcp","required":false},{"goName":"Interface","goType":"string","key":"interface-name","required":false},{"goName":"RoutingMark","goType":"int","key":"routing-mark","required":false},{"goName":"IPVersion","goType":"C.DNSPrefer","key":"ip-version","required":false},{"goName":"DialerProxy","goType":"string","key":"dialer-proxy","required":false},{"goName":"Name","goType":"string","key":"name","required":true},{"goName":"Server","goType":"string","key":"server","required":true},{"goName":"Port","goType":"int","key":"port","required":false},{"goName":"PortRange","goType":"string","key":"port-range","required":false},{"goName":"Transport","goType":"string","key":"transport","required":true},{"goName":"UDP","goType":"bool","key":"udp","required":false},{"goName":"UserName","goType":"string","key":"username","required":true},{"goName":"Password","goType":"string","key":"password","required":true},{"goName":"Multiplexing","goType":"string","key":"multiplexing","required":false},{"goName":"HandshakeMode","goType":"string","key":"handshake-mode","required":false},{"goName":"TrafficPattern","goType":"string","key":"traffic-pattern","required":false}],"openvpn":[{"goName":"TFO","goType":"bool","key":"tfo","required":false},{"goName":"MPTCP","goType":"bool","key":"mptcp","required":false},{"goName":"Interface","goType":"string","key":"interface-name","required":false},{"goName":"RoutingMark","goType":"int","key":"routing-mark","required":false},{"goName":"IPVersion","goType":"C.DNSPrefer","key":"ip-version","required":false},{"goName":"DialerProxy","goType":"string","key":"dialer-proxy","required":false},{"goName":"Name","goType":"string","key":"name","required":true},{"goName":"Server","goType":"string","key":"server","required":true},{"goName":"Port","goType":"int","key":"port","required":true},{"goName":"Proto","goType":"string","key":"proto","required":false},{"goName":"Dev","goType":"string","key":"dev","required":false},{"goName":"Cipher","goType":"string","key":"cipher","required":false},{"goName":"DataCiphers","goType":"[]string","key":"data-ciphers","required":false},{"goName":"DataCipherFallback","goType":"string","key":"data-ciphers-fallback","required":false},{"goName":"Auth","goType":"string","key":"auth","required":false},{"goName":"CompLZO","goType":"string","key":"comp-lzo","required":false},{"goName":"CA","goType":"string","key":"ca","required":true},{"goName":"Cert","goType":"string","key":"cert","required":false},{"goName":"Key","goType":"string","key":"key","required":false},{"goName":"TLSAuth","goType":"string","key":"tls-auth","required":false},{"goName":"KeyDirection","goType":"string","key":"key-direction","required":false},{"goName":"TLSCrypt","goType":"string","key":"tls-crypt","required":false},{"goName":"TLSCryptV2","goType":"string","key":"tls-crypt-v2","required":false},{"goName":"Username","goType":"string","key":"username","required":false},{"goName":"Password","goType":"string","key":"password","required":false},{"goName":"PeerInfo","goType":"map[string]string","key":"peer-info","required":false},{"goName":"Ping","goType":"int","key":"ping","required":false},{"goName":"PingRestart","goType":"int","key":"ping-restart","required":false},{"goName":"TranWindow","goType":"*int","key":"tran-window","required":false},{"goName":"HandshakeTimeout","goType":"int","key":"handshake-timeout","required":false},{"goName":"MTU","goType":"int","key":"mtu","required":false},{"goName":"UDP","goType":"bool","key":"udp","required":false},{"goName":"IPStack","goType":"IPStackOption","key":"ip-stack","nested":[{"goName":"Mode","goType":"string","key":"mode","required":false},{"goName":"CongestionController","goType":"string","key":"congestion-controller","required":false}],"required":false},{"goName":"RemoteDnsResolve","goType":"bool","key":"remote-dns-resolve","required":false},{"goName":"Dns","goType":"[]string","key":"dns","required":false}],"reject":[{"goName":"TFO","goType":"bool","key":"tfo","required":false},{"goName":"MPTCP","goType":"bool","key":"mptcp","required":false},{"goName":"Interface","goType":"string","key":"interface-name","required":false},{"goName":"RoutingMark","goType":"int","key":"routing-mark","required":false},{"goName":"IPVersion","goType":"C.DNSPrefer","key":"ip-version","required":false},{"goName":"DialerProxy","goType":"string","key":"dialer-proxy","required":false},{"goName":"Name","goType":"string","key":"name","required":true}],"rematch":[{"goName":"TFO","goType":"bool","key":"tfo","required":false},{"goName":"MPTCP","goType":"bool","key":"mptcp","required":false},{"goName":"Interface","goType":"string","key":"interface-name","required":false},{"goName":"RoutingMark","goType":"int","key":"routing-mark","required":false},{"goName":"IPVersion","goType":"C.DNSPrefer","key":"ip-version","required":false},{"goName":"DialerProxy","goType":"string","key":"dialer-proxy","required":false},{"goName":"Name","goType":"string","key":"name","required":true},{"goName":"TargetRematchName","goType":"*string","key":"target-rematch-name","required":false},{"goName":"TargetSubRule","goType":"*string","key":"target-sub-rule","required":false}],"shadowquic":[{"goName":"TFO","goType":"bool","key":"tfo","required":false},{"goName":"MPTCP","goType":"bool","key":"mptcp","required":false},{"goName":"Interface","goType":"string","key":"interface-name","required":false},{"goName":"RoutingMark","goType":"int","key":"routing-mark","required":false},{"goName":"IPVersion","goType":"C.DNSPrefer","key":"ip-version","required":false},{"goName":"DialerProxy","goType":"string","key":"dialer-proxy","required":false},{"goName":"Name","goType":"string","key":"name","required":true},{"goName":"Server","goType":"string","key":"server","required":true},{"goName":"Port","goType":"int","key":"port","required":true},{"goName":"Username","goType":"string","key":"username","required":false},{"goName":"Password","goType":"string","key":"password","required":false},{"goName":"SNI","goType":"string","key":"sni","required":false},{"goName":"ALPN","goType":"[]string","key":"alpn","required":false},{"goName":"QUICVersions","goType":"[]string","key":"quic-versions","required":false},{"goName":"UDPOverStream","goType":"bool","key":"udp-over-stream","required":false},{"goName":"ZeroRTT","goType":"bool","key":"zero-rtt","required":false},{"goName":"KeepAliveInterval","goType":"int","key":"keep-alive-interval","required":false},{"goName":"CongestionController","goType":"string","key":"congestion-controller","required":false},{"goName":"Up","goType":"string","key":"up","required":false},{"goName":"Down","goType":"string","key":"down","required":false},{"goName":"CWND","goType":"int","key":"cwnd","required":false},{"goName":"BBRProfile","goType":"string","key":"bbr-profile","required":false},{"goName":"ReceiveWindowConn","goType":"int","key":"recv-window-conn","required":false},{"goName":"ReceiveWindow","goType":"int","key":"recv-window","required":false},{"goName":"DisableMTUDiscovery","goType":"bool","key":"disable-mtu-discovery","required":false},{"goName":"MaxDatagramFrameSize","goType":"int","key":"max-datagram-frame-size","required":false},{"goName":"MaxOpenStreams","goType":"int","key":"max-open-streams","required":false}],"snell":[{"goName":"TFO","goType":"bool","key":"tfo","required":false},{"goName":"MPTCP","goType":"bool","key":"mptcp","required":false},{"goName":"Interface","goType":"string","key":"interface-name","required":false},{"goName":"RoutingMark","goType":"int","key":"routing-mark","required":false},{"goName":"IPVersion","goType":"C.DNSPrefer","key":"ip-version","required":false},{"goName":"DialerProxy","goType":"string","key":"dialer-proxy","required":false},{"goName":"Name","goType":"string","key":"name","required":true},{"goName":"Server","goType":"string","key":"server","required":true},{"goName":"Port","goType":"int","key":"port","required":true},{"goName":"Psk","goType":"string","key":"psk","required":true},{"goName":"UDP","goType":"bool","key":"udp","required":false},{"goName":"Version","goType":"int","key":"version","required":false},{"goName":"Reuse","goType":"bool","key":"reuse","required":false},{"goName":"ObfsOpts","goType":"map[string]any","key":"obfs-opts","required":false},{"goName":"ClientFingerprint","goType":"string","key":"client-fingerprint","required":false},{"goName":"Mode","goType":"string","key":"mode","required":false},{"goName":"UserKey","goType":"string","key":"user-key","required":false}],"sntp-eclipse":[{"goName":"TFO","goType":"bool","key":"tfo","required":false},{"goName":"MPTCP","goType":"bool","key":"mptcp","required":false},{"goName":"Interface","goType":"string","key":"interface-name","required":false},{"goName":"RoutingMark","goType":"int","key":"routing-mark","required":false},{"goName":"IPVersion","goType":"C.DNSPrefer","key":"ip-version","required":false},{"goName":"DialerProxy","goType":"string","key":"dialer-proxy","required":false},{"goName":"Name","goType":"string","key":"name","required":true},{"goName":"Server","goType":"string","key":"server","required":true},{"goName":"Port","goType":"int","key":"port","required":true},{"goName":"UUID","goType":"string","key":"uuid","required":true},{"goName":"ServerPublicKey","goType":"string","key":"server-public-key","required":true},{"goName":"Mode","goType":"string","key":"mode","required":false},{"goName":"UDP","goType":"bool","key":"udp","required":false}],"socks5":[{"goName":"TFO","goType":"bool","key":"tfo","required":false},{"goName":"MPTCP","goType":"bool","key":"mptcp","required":false},{"goName":"Interface","goType":"string","key":"interface-name","required":false},{"goName":"RoutingMark","goType":"int","key":"routing-mark","required":false},{"goName":"IPVersion","goType":"C.DNSPrefer","key":"ip-version","required":false},{"goName":"DialerProxy","goType":"string","key":"dialer-proxy","required":false},{"goName":"Name","goType":"string","key":"name","required":true},{"goName":"Server","goType":"string","key":"server","required":true},{"goName":"Port","goType":"int","key":"port","required":true},{"goName":"UserName","goType":"string","key":"username","required":false},{"goName":"Password","goType":"string","key":"password","required":false},{"goName":"TLS","goType":"bool","key":"tls","required":false},{"goName":"UDP","goType":"bool","key":"udp","required":false},{"goName":"SkipCertVerify","goType":"bool","key":"skip-cert-verify","required":false},{"goName":"NameCertVerify","goType":"string","key":"name-cert-verify","required":false},{"goName":"Fingerprint","goType":"string","key":"fingerprint","required":false},{"goName":"Certificate","goType":"string","key":"certificate","required":false},{"goName":"PrivateKey","goType":"string","key":"private-key","required":false}],"ss":[{"goName":"TFO","goType":"bool","key":"tfo","required":false},{"goName":"MPTCP","goType":"bool","key":"mptcp","required":false},{"goName":"Interface","goType":"string","key":"interface-name","required":false},{"goName":"RoutingMark","goType":"int","key":"routing-mark","required":false},{"goName":"IPVersion","goType":"C.DNSPrefer","key":"ip-version","required":false},{"goName":"DialerProxy","goType":"string","key":"dialer-proxy","required":false},{"goName":"Name","goType":"string","key":"name","required":true},{"goName":"Server","goType":"string","key":"server","required":true},{"goName":"Port","goType":"int","key":"port","required":true},{"goName":"Password","goType":"string","key":"password","required":true},{"goName":"Cipher","goType":"string","key":"cipher","required":true},{"goName":"UDP","goType":"bool","key":"udp","required":false},{"goName":"Plugin","goType":"string","key":"plugin","required":false},{"goName":"PluginOpts","goType":"map[string]any","key":"plugin-opts","required":false},{"goName":"UDPOverTCP","goType":"bool","key":"udp-over-tcp","required":false},{"goName":"UDPOverTCPVersion","goType":"int","key":"udp-over-tcp-version","required":false},{"goName":"ClientFingerprint","goType":"string","key":"client-fingerprint","required":false}],"ssh":[{"goName":"TFO","goType":"bool","key":"tfo","required":false},{"goName":"MPTCP","goType":"bool","key":"mptcp","required":false},{"goName":"Interface","goType":"string","key":"interface-name","required":false},{"goName":"RoutingMark","goType":"int","key":"routing-mark","required":false},{"goName":"IPVersion","goType":"C.DNSPrefer","key":"ip-version","required":false},{"goName":"DialerProxy","goType":"string","key":"dialer-proxy","required":false},{"goName":"Name","goType":"string","key":"name","required":true},{"goName":"Server","goType":"string","key":"server","required":true},{"goName":"Port","goType":"int","key":"port","required":true},{"goName":"UserName","goType":"string","key":"username","required":true},{"goName":"Password","goType":"string","key":"password","required":false},{"goName":"PrivateKey","goType":"string","key":"private-key","required":false},{"goName":"PrivateKeyPassphrase","goType":"string","key":"private-key-passphrase","required":false},{"goName":"HostKey","goType":"[]string","key":"host-key","required":false},{"goName":"HostKeyAlgorithms","goType":"[]string","key":"host-key-algorithms","required":false}],"ssr":[{"goName":"TFO","goType":"bool","key":"tfo","required":false},{"goName":"MPTCP","goType":"bool","key":"mptcp","required":false},{"goName":"Interface","goType":"string","key":"interface-name","required":false},{"goName":"RoutingMark","goType":"int","key":"routing-mark","required":false},{"goName":"IPVersion","goType":"C.DNSPrefer","key":"ip-version","required":false},{"goName":"DialerProxy","goType":"string","key":"dialer-proxy","required":false},{"goName":"Name","goType":"string","key":"name","required":true},{"goName":"Server","goType":"string","key":"server","required":true},{"goName":"Port","goType":"int","key":"port","required":true},{"goName":"Password","goType":"string","key":"password","required":true},{"goName":"Cipher","goType":"string","key":"cipher","required":true},{"goName":"Obfs","goType":"string","key":"obfs","required":true},{"goName":"ObfsParam","goType":"string","key":"obfs-param","required":false},{"goName":"Protocol","goType":"string","key":"protocol","required":true},{"goName":"ProtocolParam","goType":"string","key":"protocol-param","required":false},{"goName":"UDP","goType":"bool","key":"udp","required":false}],"sudoku":[{"goName":"TFO","goType":"bool","key":"tfo","required":false},{"goName":"MPTCP","goType":"bool","key":"mptcp","required":false},{"goName":"Interface","goType":"string","key":"interface-name","required":false},{"goName":"RoutingMark","goType":"int","key":"routing-mark","required":false},{"goName":"IPVersion","goType":"C.DNSPrefer","key":"ip-version","required":false},{"goName":"DialerProxy","goType":"string","key":"dialer-proxy","required":false},{"goName":"Name","goType":"string","key":"name","required":true},{"goName":"Server","goType":"string","key":"server","required":true},{"goName":"Port","goType":"int","key":"port","required":true},{"goName":"Key","goType":"string","key":"key","required":true},{"goName":"AEADMethod","goType":"string","key":"aead-method","required":false},{"goName":"PaddingMin","goType":"*int","key":"padding-min","required":false},{"goName":"PaddingMax","goType":"*int","key":"padding-max","required":false},{"goName":"TableType","goType":"string","key":"table-type","required":false},{"goName":"EnablePureDownlink","goType":"*bool","key":"enable-pure-downlink","required":false},{"goName":"HTTPMask","goType":"*bool","key":"http-mask","required":false},{"goName":"HTTPMaskMode","goType":"string","key":"http-mask-mode","required":false},{"goName":"HTTPMaskTLS","goType":"bool","key":"http-mask-tls","required":false},{"goName":"HTTPMaskHost","goType":"string","key":"http-mask-host","required":false},{"goName":"PathRoot","goType":"string","key":"path-root","required":false},{"goName":"Multiplex","goType":"string","key":"multiplex","required":false},{"goName":"HTTPMaskMultiplex","goType":"string","key":"http-mask-multiplex","required":false},{"goName":"HTTPMaskOptions","goType":"*SudokuHTTPMaskOptions","key":"httpmask","nested":[{"goName":"Disable","goType":"bool","key":"disable","required":false},{"goName":"Mode","goType":"string","key":"mode","required":false},{"goName":"TLS","goType":"bool","key":"tls","required":false},{"goName":"Host","goType":"string","key":"host","required":false},{"goName":"PathRoot","goType":"string","key":"path-root","required":false},{"goName":"Multiplex","goType":"string","key":"multiplex","required":false}],"required":false},{"goName":"CustomTable","goType":"string","key":"custom-table","required":false},{"goName":"CustomTables","goType":"[]string","key":"custom-tables","required":false}],"tailscale":[{"goName":"TFO","goType":"bool","key":"tfo","required":false},{"goName":"MPTCP","goType":"bool","key":"mptcp","required":false},{"goName":"Interface","goType":"string","key":"interface-name","required":false},{"goName":"RoutingMark","goType":"int","key":"routing-mark","required":false},{"goName":"IPVersion","goType":"C.DNSPrefer","key":"ip-version","required":false},{"goName":"DialerProxy","goType":"string","key":"dialer-proxy","required":false},{"goName":"Name","goType":"string","key":"name","required":true},{"goName":"Hostname","goType":"string","key":"hostname","required":false},{"goName":"AuthKey","goType":"string","key":"auth-key","required":false},{"goName":"ControlURL","goType":"string","key":"control-url","required":false},{"goName":"StateDir","goType":"string","key":"state-dir","required":false},{"goName":"Ephemeral","goType":"bool","key":"ephemeral","required":false},{"goName":"UDP","goType":"bool","key":"udp","required":false},{"goName":"AcceptRoutes","goType":"*bool","key":"accept-routes","required":false},{"goName":"ExitNode","goType":"string","key":"exit-node","required":false},{"goName":"ExitNodeAllowLANAccess","goType":"*bool","key":"exit-node-allow-lan-access","required":false}],"trojan":[{"goName":"TFO","goType":"bool","key":"tfo","required":false},{"goName":"MPTCP","goType":"bool","key":"mptcp","required":false},{"goName":"Interface","goType":"string","key":"interface-name","required":false},{"goName":"RoutingMark","goType":"int","key":"routing-mark","required":false},{"goName":"IPVersion","goType":"C.DNSPrefer","key":"ip-version","required":false},{"goName":"DialerProxy","goType":"string","key":"dialer-proxy","required":false},{"goName":"Name","goType":"string","key":"name","required":true},{"goName":"Server","goType":"string","key":"server","required":true},{"goName":"Port","goType":"int","key":"port","required":true},{"goName":"Password","goType":"string","key":"password","required":true},{"goName":"ALPN","goType":"[]string","key":"alpn","required":false},{"goName":"SNI","goType":"string","key":"sni","required":false},{"goName":"SkipCertVerify","goType":"bool","key":"skip-cert-verify","required":false},{"goName":"NameCertVerify","goType":"string","key":"name-cert-verify","required":false},{"goName":"Fingerprint","goType":"string","key":"fingerprint","required":false},{"goName":"Certificate","goType":"string","key":"certificate","required":false},{"goName":"PrivateKey","goType":"string","key":"private-key","required":false},{"goName":"UDP","goType":"bool","key":"udp","required":false},{"goName":"Network","goType":"string","key":"network","required":false},{"goName":"ECHOpts","goType":"ECHOptions","key":"ech-opts","nested":[{"goName":"Enable","goType":"bool","key":"enable","required":false},{"goName":"Config","goType":"string","key":"config","required":false},{"goName":"QueryServerName","goType":"string","key":"query-server-name","required":false}],"required":false},{"goName":"ShadowTLSOpts","goType":"ShadowTLSOptions","key":"shadow-tls-opts","nested":[{"goName":"Password","goType":"string","key":"password","required":false},{"goName":"Version","goType":"int","key":"version","required":false}],"required":false},{"goName":"RestlsOpts","goType":"RestlsOptions","key":"restls-opts","nested":[{"goName":"Password","goType":"string","key":"password","required":false},{"goName":"VersionHint","goType":"string","key":"version-hint","required":false},{"goName":"RestlsScript","goType":"string","key":"restls-script","required":false}],"required":false},{"goName":"JLSOpts","goType":"JLSOptions","key":"jls-opts","nested":[{"goName":"Username","goType":"string","key":"username","required":true},{"goName":"Password","goType":"string","key":"password","required":true}],"required":false},{"goName":"RealityOpts","goType":"RealityOptions","key":"reality-opts","nested":[{"goName":"PublicKey","goType":"string","key":"public-key","required":true},{"goName":"ShortID","goType":"string","key":"short-id","required":false},{"goName":"SupportX25519MLKEM768","goType":"bool","key":"support-x25519mlkem768","required":false}],"required":false},{"goName":"GrpcOpts","goType":"GrpcOptions","key":"grpc-opts","nested":[{"goName":"GrpcServiceName","goType":"string","key":"grpc-service-name","required":false},{"goName":"GrpcUserAgent","goType":"string","key":"grpc-user-agent","required":false},{"goName":"PingInterval","goType":"int","key":"ping-interval","required":false},{"goName":"MaxConnections","goType":"int","key":"max-connections","required":false},{"goName":"MinStreams","goType":"int","key":"min-streams","required":false},{"goName":"MaxStreams","goType":"int","key":"max-streams","required":false}],"required":false},{"goName":"WSOpts","goType":"WSOptions","key":"ws-opts","nested":[{"goName":"Path","goType":"string","key":"path","required":false},{"goName":"Headers","goType":"map[string]string","key":"headers","required":false},{"goName":"MaxEarlyData","goType":"int","key":"max-early-data","required":false},{"goName":"EarlyDataHeaderName","goType":"string","key":"early-data-header-name","required":false},{"goName":"V2rayHttpUpgrade","goType":"bool","key":"v2ray-http-upgrade","required":false},{"goName":"V2rayHttpUpgradeFastOpen","goType":"bool","key":"v2ray-http-upgrade-fast-open","required":false}],"required":false},{"goName":"SSOpts","goType":"TrojanSSOption","key":"ss-opts","nested":[{"goName":"Enabled","goType":"bool","key":"enabled","required":false},{"goName":"Method","goType":"string","key":"method","required":false},{"goName":"Password","goType":"string","key":"password","required":false}],"required":false},{"goName":"ClientFingerprint","goType":"string","key":"client-fingerprint","required":false}],"trusttunnel":[{"goName":"TFO","goType":"bool","key":"tfo","required":false},{"goName":"MPTCP","goType":"bool","key":"mptcp","required":false},{"goName":"Interface","goType":"string","key":"interface-name","required":false},{"goName":"RoutingMark","goType":"int","key":"routing-mark","required":false},{"goName":"IPVersion","goType":"C.DNSPrefer","key":"ip-version","required":false},{"goName":"DialerProxy","goType":"string","key":"dialer-proxy","required":false},{"goName":"Name","goType":"string","key":"name","required":true},{"goName":"Server","goType":"string","key":"server","required":true},{"goName":"Port","goType":"int","key":"port","required":true},{"goName":"UserName","goType":"string","key":"username","required":false},{"goName":"Password","goType":"string","key":"password","required":false},{"goName":"ALPN","goType":"[]string","key":"alpn","required":false},{"goName":"SNI","goType":"string","key":"sni","required":false},{"goName":"ECHOpts","goType":"ECHOptions","key":"ech-opts","nested":[{"goName":"Enable","goType":"bool","key":"enable","required":false},{"goName":"Config","goType":"string","key":"config","required":false},{"goName":"QueryServerName","goType":"string","key":"query-server-name","required":false}],"required":false},{"goName":"ClientFingerprint","goType":"string","key":"client-fingerprint","required":false},{"goName":"SkipCertVerify","goType":"bool","key":"skip-cert-verify","required":false},{"goName":"NameCertVerify","goType":"string","key":"name-cert-verify","required":false},{"goName":"Fingerprint","goType":"string","key":"fingerprint","required":false},{"goName":"Certificate","goType":"string","key":"certificate","required":false},{"goName":"PrivateKey","goType":"string","key":"private-key","required":false},{"goName":"UDP","goType":"bool","key":"udp","required":false},{"goName":"HealthCheck","goType":"bool","key":"health-check","required":false},{"goName":"Quic","goType":"bool","key":"quic","required":false},{"goName":"CongestionController","goType":"string","key":"congestion-controller","required":false},{"goName":"CWND","goType":"int","key":"cwnd","required":false},{"goName":"BBRProfile","goType":"string","key":"bbr-profile","required":false},{"goName":"MaxConnections","goType":"int","key":"max-connections","required":false},{"goName":"MinStreams","goType":"int","key":"min-streams","required":false},{"goName":"MaxStreams","goType":"int","key":"max-streams","required":false}],"tuic":[{"goName":"TFO","goType":"bool","key":"tfo","required":false},{"goName":"MPTCP","goType":"bool","key":"mptcp","required":false},{"goName":"Interface","goType":"string","key":"interface-name","required":false},{"goName":"RoutingMark","goType":"int","key":"routing-mark","required":false},{"goName":"IPVersion","goType":"C.DNSPrefer","key":"ip-version","required":false},{"goName":"DialerProxy","goType":"string","key":"dialer-proxy","required":false},{"goName":"Name","goType":"string","key":"name","required":true},{"goName":"Server","goType":"string","key":"server","required":true},{"goName":"Port","goType":"int","key":"port","required":true},{"goName":"Token","goType":"string","key":"token","required":false},{"goName":"UUID","goType":"string","key":"uuid","required":false},{"goName":"Password","goType":"string","key":"password","required":false},{"goName":"Ip","goType":"string","key":"ip","required":false},{"goName":"HeartbeatInterval","goType":"int","key":"heartbeat-interval","required":false},{"goName":"ALPN","goType":"[]string","key":"alpn","required":false},{"goName":"ReduceRtt","goType":"bool","key":"reduce-rtt","required":false},{"goName":"RequestTimeout","goType":"int","key":"request-timeout","required":false},{"goName":"UdpRelayMode","goType":"string","key":"udp-relay-mode","required":false},{"goName":"CongestionController","goType":"string","key":"congestion-controller","required":false},{"goName":"DisableSni","goType":"bool","key":"disable-sni","required":false},{"goName":"MaxUdpRelayPacketSize","goType":"int","key":"max-udp-relay-packet-size","required":false},{"goName":"FastOpen","goType":"bool","key":"fast-open","required":false},{"goName":"MaxOpenStreams","goType":"int","key":"max-open-streams","required":false},{"goName":"CWND","goType":"int","key":"cwnd","required":false},{"goName":"BBRProfile","goType":"string","key":"bbr-profile","required":false},{"goName":"SkipCertVerify","goType":"bool","key":"skip-cert-verify","required":false},{"goName":"NameCertVerify","goType":"string","key":"name-cert-verify","required":false},{"goName":"Fingerprint","goType":"string","key":"fingerprint","required":false},{"goName":"Certificate","goType":"string","key":"certificate","required":false},{"goName":"PrivateKey","goType":"string","key":"private-key","required":false},{"goName":"ReceiveWindowConn","goType":"int","key":"recv-window-conn","required":false},{"goName":"ReceiveWindow","goType":"int","key":"recv-window","required":false},{"goName":"DisableMTUDiscovery","goType":"bool","key":"disable-mtu-discovery","required":false},{"goName":"MaxDatagramFrameSize","goType":"int","key":"max-datagram-frame-size","required":false},{"goName":"SNI","goType":"string","key":"sni","required":false},{"goName":"ECHOpts","goType":"ECHOptions","key":"ech-opts","nested":[{"goName":"Enable","goType":"bool","key":"enable","required":false},{"goName":"Config","goType":"string","key":"config","required":false},{"goName":"QueryServerName","goType":"string","key":"query-server-name","required":false}],"required":false},{"goName":"UDPOverStream","goType":"bool","key":"udp-over-stream","required":false},{"goName":"UDPOverStreamVersion","goType":"int","key":"udp-over-stream-version","required":false}],"vless":[{"goName":"TFO","goType":"bool","key":"tfo","required":false},{"goName":"MPTCP","goType":"bool","key":"mptcp","required":false},{"goName":"Interface","goType":"string","key":"interface-name","required":false},{"goName":"RoutingMark","goType":"int","key":"routing-mark","required":false},{"goName":"IPVersion","goType":"C.DNSPrefer","key":"ip-version","required":false},{"goName":"DialerProxy","goType":"string","key":"dialer-proxy","required":false},{"goName":"Name","goType":"string","key":"name","required":true},{"goName":"Server","goType":"string","key":"server","required":true},{"goName":"Port","goType":"int","key":"port","required":true},{"goName":"UUID","goType":"string","key":"uuid","required":true},{"goName":"Flow","goType":"string","key":"flow","required":false},{"goName":"TLS","goType":"bool","key":"tls","required":false},{"goName":"ALPN","goType":"[]string","key":"alpn","required":false},{"goName":"UDP","goType":"bool","key":"udp","required":false},{"goName":"PacketAddr","goType":"bool","key":"packet-addr","required":false},{"goName":"XUDP","goType":"bool","key":"xudp","required":false},{"goName":"PacketEncoding","goType":"string","key":"packet-encoding","required":false},{"goName":"Encryption","goType":"string","key":"encryption","required":false},{"goName":"Network","goType":"string","key":"network","required":false},{"goName":"ECHOpts","goType":"ECHOptions","key":"ech-opts","nested":[{"goName":"Enable","goType":"bool","key":"enable","required":false},{"goName":"Config","goType":"string","key":"config","required":false},{"goName":"QueryServerName","goType":"string","key":"query-server-name","required":false}],"required":false},{"goName":"ShadowTLSOpts","goType":"ShadowTLSOptions","key":"shadow-tls-opts","nested":[{"goName":"Password","goType":"string","key":"password","required":false},{"goName":"Version","goType":"int","key":"version","required":false}],"required":false},{"goName":"RestlsOpts","goType":"RestlsOptions","key":"restls-opts","nested":[{"goName":"Password","goType":"string","key":"password","required":false},{"goName":"VersionHint","goType":"string","key":"version-hint","required":false},{"goName":"RestlsScript","goType":"string","key":"restls-script","required":false}],"required":false},{"goName":"JLSOpts","goType":"JLSOptions","key":"jls-opts","nested":[{"goName":"Username","goType":"string","key":"username","required":true},{"goName":"Password","goType":"string","key":"password","required":true}],"required":false},{"goName":"RealityOpts","goType":"RealityOptions","key":"reality-opts","nested":[{"goName":"PublicKey","goType":"string","key":"public-key","required":true},{"goName":"ShortID","goType":"string","key":"short-id","required":false},{"goName":"SupportX25519MLKEM768","goType":"bool","key":"support-x25519mlkem768","required":false}],"required":false},{"goName":"HTTPOpts","goType":"HTTPOptions","key":"http-opts","nested":[{"goName":"Method","goType":"string","key":"method","required":false},{"goName":"Path","goType":"[]string","key":"path","required":false},{"goName":"Headers","goType":"map[string][]string","key":"headers","required":false}],"required":false},{"goName":"HTTP2Opts","goType":"HTTP2Options","key":"h2-opts","nested":[{"goName":"Host","goType":"[]string","key":"host","required":false},{"goName":"Path","goType":"string","key":"path","required":false}],"required":false},{"goName":"GrpcOpts","goType":"GrpcOptions","key":"grpc-opts","nested":[{"goName":"GrpcServiceName","goType":"string","key":"grpc-service-name","required":false},{"goName":"GrpcUserAgent","goType":"string","key":"grpc-user-agent","required":false},{"goName":"PingInterval","goType":"int","key":"ping-interval","required":false},{"goName":"MaxConnections","goType":"int","key":"max-connections","required":false},{"goName":"MinStreams","goType":"int","key":"min-streams","required":false},{"goName":"MaxStreams","goType":"int","key":"max-streams","required":false}],"required":false},{"goName":"WSOpts","goType":"WSOptions","key":"ws-opts","nested":[{"goName":"Path","goType":"string","key":"path","required":false},{"goName":"Headers","goType":"map[string]string","key":"headers","required":false},{"goName":"MaxEarlyData","goType":"int","key":"max-early-data","required":false},{"goName":"EarlyDataHeaderName","goType":"string","key":"early-data-header-name","required":false},{"goName":"V2rayHttpUpgrade","goType":"bool","key":"v2ray-http-upgrade","required":false},{"goName":"V2rayHttpUpgradeFastOpen","goType":"bool","key":"v2ray-http-upgrade-fast-open","required":false}],"required":false},{"goName":"XHTTPOpts","goType":"XHTTPOptions","key":"xhttp-opts","nested":[{"goName":"Path","goType":"string","key":"path","required":false},{"goName":"Host","goType":"string","key":"host","required":false},{"goName":"Mode","goType":"string","key":"mode","required":false},{"goName":"Headers","goType":"map[string]string","key":"headers","required":false},{"goName":"NoGRPCHeader","goType":"bool","key":"no-grpc-header","required":false},{"goName":"XPaddingBytes","goType":"string","key":"x-padding-bytes","required":false},{"goName":"XPaddingObfsMode","goType":"bool","key":"x-padding-obfs-mode","required":false},{"goName":"XPaddingKey","goType":"string","key":"x-padding-key","required":false},{"goName":"XPaddingHeader","goType":"string","key":"x-padding-header","required":false},{"goName":"XPaddingPlacement","goType":"string","key":"x-padding-placement","required":false},{"goName":"XPaddingMethod","goType":"string","key":"x-padding-method","required":false},{"goName":"UplinkHTTPMethod","goType":"string","key":"uplink-http-method","required":false},{"goName":"SessionPlacement","goType":"string","key":"session-placement","required":false},{"goName":"SessionKey","goType":"string","key":"session-key","required":false},{"goName":"SessionTable","goType":"string","key":"session-table","required":false},{"goName":"SessionLength","goType":"string","key":"session-length","required":false},{"goName":"SeqPlacement","goType":"string","key":"seq-placement","required":false},{"goName":"SeqKey","goType":"string","key":"seq-key","required":false},{"goName":"UplinkDataPlacement","goType":"string","key":"uplink-data-placement","required":false},{"goName":"UplinkDataKey","goType":"string","key":"uplink-data-key","required":false},{"goName":"UplinkChunkSize","goType":"string","key":"uplink-chunk-size","required":false},{"goName":"ScMaxEachPostBytes","goType":"string","key":"sc-max-each-post-bytes","required":false},{"goName":"ScMinPostsIntervalMs","goType":"string","key":"sc-min-posts-interval-ms","required":false},{"goName":"ReuseSettings","goType":"*XHTTPReuseSettings","key":"reuse-settings","nested":[{"goName":"MaxConcurrency","goType":"string","key":"max-concurrency","required":false},{"goName":"MaxConnections","goType":"string","key":"max-connections","required":false},{"goName":"CMaxReuseTimes","goType":"string","key":"c-max-reuse-times","required":false},{"goName":"HMaxRequestTimes","goType":"string","key":"h-max-request-times","required":false},{"goName":"HMaxReusableSecs","goType":"string","key":"h-max-reusable-secs","required":false},{"goName":"HKeepAlivePeriod","goType":"int","key":"h-keep-alive-period","required":false}],"required":false},{"goName":"DownloadSettings","goType":"*XHTTPDownloadSettings","key":"download-settings","nested":[{"goName":"Path","goType":"*string","key":"path","required":false},{"goName":"Host","goType":"*string","key":"host","required":false},{"goName":"Headers","goType":"*map[string]string","key":"headers","required":false},{"goName":"ReuseSettings","goType":"*XHTTPReuseSettings","key":"reuse-settings","nested":[{"goName":"MaxConcurrency","goType":"string","key":"max-concurrency","required":false},{"goName":"MaxConnections","goType":"string","key":"max-connections","required":false},{"goName":"CMaxReuseTimes","goType":"string","key":"c-max-reuse-times","required":false},{"goName":"HMaxRequestTimes","goType":"string","key":"h-max-request-times","required":false},{"goName":"HMaxReusableSecs","goType":"string","key":"h-max-reusable-secs","required":false},{"goName":"HKeepAlivePeriod","goType":"int","key":"h-keep-alive-period","required":false}],"required":false},{"goName":"Server","goType":"*string","key":"server","required":false},{"goName":"Port","goType":"*int","key":"port","required":false},{"goName":"TLS","goType":"*bool","key":"tls","required":false},{"goName":"ALPN","goType":"*[]string","key":"alpn","required":false},{"goName":"ECHOpts","goType":"*ECHOptions","key":"ech-opts","nested":[{"goName":"Enable","goType":"bool","key":"enable","required":false},{"goName":"Config","goType":"string","key":"config","required":false},{"goName":"QueryServerName","goType":"string","key":"query-server-name","required":false}],"required":false},{"goName":"ShadowTLSOpts","goType":"*ShadowTLSOptions","key":"shadow-tls-opts","nested":[{"goName":"Password","goType":"string","key":"password","required":false},{"goName":"Version","goType":"int","key":"version","required":false}],"required":false},{"goName":"RestlsOpts","goType":"*RestlsOptions","key":"restls-opts","nested":[{"goName":"Password","goType":"string","key":"password","required":false},{"goName":"VersionHint","goType":"string","key":"version-hint","required":false},{"goName":"RestlsScript","goType":"string","key":"restls-script","required":false}],"required":false},{"goName":"JLSOpts","goType":"*JLSOptions","key":"jls-opts","nested":[{"goName":"Username","goType":"string","key":"username","required":true},{"goName":"Password","goType":"string","key":"password","required":true}],"required":false},{"goName":"RealityOpts","goType":"*RealityOptions","key":"reality-opts","nested":[{"goName":"PublicKey","goType":"string","key":"public-key","required":true},{"goName":"ShortID","goType":"string","key":"short-id","required":false},{"goName":"SupportX25519MLKEM768","goType":"bool","key":"support-x25519mlkem768","required":false}],"required":false},{"goName":"SkipCertVerify","goType":"*bool","key":"skip-cert-verify","required":false},{"goName":"NameCertVerify","goType":"*string","key":"name-cert-verify","required":false},{"goName":"Fingerprint","goType":"*string","key":"fingerprint","required":false},{"goName":"Certificate","goType":"*string","key":"certificate","required":false},{"goName":"PrivateKey","goType":"*string","key":"private-key","required":false},{"goName":"ServerName","goType":"*string","key":"servername","required":false},{"goName":"ClientFingerprint","goType":"*string","key":"client-fingerprint","required":false}],"required":false}],"required":false},{"goName":"WSHeaders","goType":"map[string]string","key":"ws-headers","required":false},{"goName":"SkipCertVerify","goType":"bool","key":"skip-cert-verify","required":false},{"goName":"NameCertVerify","goType":"string","key":"name-cert-verify","required":false},{"goName":"Fingerprint","goType":"string","key":"fingerprint","required":false},{"goName":"Certificate","goType":"string","key":"certificate","required":false},{"goName":"PrivateKey","goType":"string","key":"private-key","required":false},{"goName":"ServerName","goType":"string","key":"servername","required":false},{"goName":"ClientFingerprint","goType":"string","key":"client-fingerprint","required":false}],"vmess":[{"goName":"TFO","goType":"bool","key":"tfo","required":false},{"goName":"MPTCP","goType":"bool","key":"mptcp","required":false},{"goName":"Interface","goType":"string","key":"interface-name","required":false},{"goName":"RoutingMark","goType":"int","key":"routing-mark","required":false},{"goName":"IPVersion","goType":"C.DNSPrefer","key":"ip-version","required":false},{"goName":"DialerProxy","goType":"string","key":"dialer-proxy","required":false},{"goName":"Name","goType":"string","key":"name","required":true},{"goName":"Server","goType":"string","key":"server","required":true},{"goName":"Port","goType":"int","key":"port","required":true},{"goName":"UUID","goType":"string","key":"uuid","required":true},{"goName":"AlterID","goType":"int","key":"alterId","required":true},{"goName":"Cipher","goType":"string","key":"cipher","required":true},{"goName":"UDP","goType":"bool","key":"udp","required":false},{"goName":"Network","goType":"string","key":"network","required":false},{"goName":"TLS","goType":"bool","key":"tls","required":false},{"goName":"ALPN","goType":"[]string","key":"alpn","required":false},{"goName":"SkipCertVerify","goType":"bool","key":"skip-cert-verify","required":false},{"goName":"NameCertVerify","goType":"string","key":"name-cert-verify","required":false},{"goName":"Fingerprint","goType":"string","key":"fingerprint","required":false},{"goName":"Certificate","goType":"string","key":"certificate","required":false},{"goName":"PrivateKey","goType":"string","key":"private-key","required":false},{"goName":"ServerName","goType":"string","key":"servername","required":false},{"goName":"ECHOpts","goType":"ECHOptions","key":"ech-opts","nested":[{"goName":"Enable","goType":"bool","key":"enable","required":false},{"goName":"Config","goType":"string","key":"config","required":false},{"goName":"QueryServerName","goType":"string","key":"query-server-name","required":false}],"required":false},{"goName":"ShadowTLSOpts","goType":"ShadowTLSOptions","key":"shadow-tls-opts","nested":[{"goName":"Password","goType":"string","key":"password","required":false},{"goName":"Version","goType":"int","key":"version","required":false}],"required":false},{"goName":"RestlsOpts","goType":"RestlsOptions","key":"restls-opts","nested":[{"goName":"Password","goType":"string","key":"password","required":false},{"goName":"VersionHint","goType":"string","key":"version-hint","required":false},{"goName":"RestlsScript","goType":"string","key":"restls-script","required":false}],"required":false},{"goName":"JLSOpts","goType":"JLSOptions","key":"jls-opts","nested":[{"goName":"Username","goType":"string","key":"username","required":true},{"goName":"Password","goType":"string","key":"password","required":true}],"required":false},{"goName":"RealityOpts","goType":"RealityOptions","key":"reality-opts","nested":[{"goName":"PublicKey","goType":"string","key":"public-key","required":true},{"goName":"ShortID","goType":"string","key":"short-id","required":false},{"goName":"SupportX25519MLKEM768","goType":"bool","key":"support-x25519mlkem768","required":false}],"required":false},{"goName":"TLSMirrorOpts","goType":"TLSMirrorOptions","key":"tlsmirror-opts","nested":[{"goName":"PrimaryKey","goType":"string","key":"primary-key","required":false},{"goName":"ExplicitNonceCipherSuites","goType":"[]uint16","key":"explicit-nonce-ciphersuites","required":false},{"goName":"DeferInstanceDerivedWriteTime","goType":"TLSMirrorTimeSpec","key":"defer-instance-derived-write-time","nested":[{"goName":"BaseNanoseconds","goType":"uint64","key":"base-nanoseconds","required":false},{"goName":"UniformRandomMultiplierNanoseconds","goType":"uint64","key":"uniform-random-multiplier-nanoseconds","required":false}],"required":false},{"goName":"TransportLayerPadding","goType":"TLSMirrorTransportLayerPadding","key":"transport-layer-padding","nested":[{"goName":"Enabled","goType":"bool","key":"enabled","required":false}],"required":false},{"goName":"ConnectionEnrolment","goType":"*TLSMirrorConnectionEnrolment","key":"connection-enrolment","nested":[{"goName":"PrimaryIngressOutbound","goType":"string","key":"primary-ingress-outbound","required":false},{"goName":"PrimaryEgressOutbound","goType":"string","key":"primary-egress-outbound","required":false}],"required":false},{"goName":"EmbeddedTrafficGenerator","goType":"TLSMirrorTrafficGenerator","key":"embedded-traffic-generator","nested":[{"goName":"Steps","goType":"[]TLSMirrorTrafficStep","key":"steps","nested":[{"goName":"Name","goType":"string","key":"name","required":false},{"goName":"Host","goType":"string","key":"host","required":false},{"goName":"Path","goType":"string","key":"path","required":false},{"goName":"Method","goType":"string","key":"method","required":false},{"goName":"Headers","goType":"[]TLSMirrorTrafficHeader","key":"headers","nested":[{"goName":"Name","goType":"string","key":"name","required":false},{"goName":"Value","goType":"string","key":"value","required":false},{"goName":"Values","goType":"[]string","key":"values","required":false}],"required":false},{"goName":"NextStep","goType":"[]TLSMirrorTrafficTransferCandidate","key":"next-step","nested":[{"goName":"Weight","goType":"int32","key":"weight","required":false},{"goName":"GotoLocation","goType":"int","key":"goto-location","required":false}],"required":false},{"goName":"ConnectionReady","goType":"bool","key":"connection-ready","required":false},{"goName":"ConnectionRecallExit","goType":"bool","key":"connection-recall-exit","required":false},{"goName":"WaitTime","goType":"TLSMirrorTimeSpec","key":"wait-time","nested":[{"goName":"BaseNanoseconds","goType":"uint64","key":"base-nanoseconds","required":false},{"goName":"UniformRandomMultiplierNanoseconds","goType":"uint64","key":"uniform-random-multiplier-nanoseconds","required":false}],"required":false},{"goName":"H2DoNotWaitForDownloadFinish","goType":"bool","key":"h2-do-not-wait-for-download-finish","required":false}],"required":false}],"required":false},{"goName":"SequenceWatermarkingEnabled","goType":"bool","key":"sequence-watermarking-enabled","required":false}],"required":false},{"goName":"MekyaOpts","goType":"MekyaOptions","key":"mekya-opts","nested":[{"goName":"URL","goType":"string","key":"url","required":false},{"goName":"H2PoolSize","goType":"int","key":"h2-pool-size","required":false},{"goName":"MaxWriteDelay","goType":"int","key":"max-write-delay","required":false},{"goName":"MaxRequestSize","goType":"int","key":"max-request-size","required":false},{"goName":"PollingIntervalInitial","goType":"int","key":"polling-interval-initial","required":false},{"goName":"MaxWriteSize","goType":"int","key":"max-write-size","required":false},{"goName":"MaxWriteDurationMs","goType":"int","key":"max-write-duration-ms","required":false},{"goName":"MaxSimultaneousWriteConnection","goType":"int","key":"max-simultaneous-write-connection","required":false},{"goName":"PacketWritingBuffer","goType":"int","key":"packet-writing-buffer","required":false},{"goName":"KCP","goType":"MKCPOptions","key":"kcp","nested":[{"goName":"MTU","goType":"uint32","key":"mtu","required":false},{"goName":"TTI","goType":"uint32","key":"tti","required":false},{"goName":"UplinkCapacity","goType":"uint32","key":"uplink-capacity","required":false},{"goName":"DownlinkCapacity","goType":"uint32","key":"downlink-capacity","required":false},{"goName":"Congestion","goType":"bool","key":"congestion","required":false},{"goName":"WriteBuffer","goType":"uint32","key":"write-buffer","required":false},{"goName":"ReadBuffer","goType":"uint32","key":"read-buffer","required":false},{"goName":"Seed","goType":"string","key":"seed","required":false},{"goName":"Header","goType":"string","key":"header","required":false}],"required":false}],"required":false},{"goName":"MKCPOpts","goType":"MKCPOptions","key":"mkcp-opts","nested":[{"goName":"MTU","goType":"uint32","key":"mtu","required":false},{"goName":"TTI","goType":"uint32","key":"tti","required":false},{"goName":"UplinkCapacity","goType":"uint32","key":"uplink-capacity","required":false},{"goName":"DownlinkCapacity","goType":"uint32","key":"downlink-capacity","required":false},{"goName":"Congestion","goType":"bool","key":"congestion","required":false},{"goName":"WriteBuffer","goType":"uint32","key":"write-buffer","required":false},{"goName":"ReadBuffer","goType":"uint32","key":"read-buffer","required":false},{"goName":"Seed","goType":"string","key":"seed","required":false},{"goName":"Header","goType":"string","key":"header","required":false}],"required":false},{"goName":"HTTPOpts","goType":"HTTPOptions","key":"http-opts","nested":[{"goName":"Method","goType":"string","key":"method","required":false},{"goName":"Path","goType":"[]string","key":"path","required":false},{"goName":"Headers","goType":"map[string][]string","key":"headers","required":false}],"required":false},{"goName":"HTTP2Opts","goType":"HTTP2Options","key":"h2-opts","nested":[{"goName":"Host","goType":"[]string","key":"host","required":false},{"goName":"Path","goType":"string","key":"path","required":false}],"required":false},{"goName":"GrpcOpts","goType":"GrpcOptions","key":"grpc-opts","nested":[{"goName":"GrpcServiceName","goType":"string","key":"grpc-service-name","required":false},{"goName":"GrpcUserAgent","goType":"string","key":"grpc-user-agent","required":false},{"goName":"PingInterval","goType":"int","key":"ping-interval","required":false},{"goName":"MaxConnections","goType":"int","key":"max-connections","required":false},{"goName":"MinStreams","goType":"int","key":"min-streams","required":false},{"goName":"MaxStreams","goType":"int","key":"max-streams","required":false}],"required":false},{"goName":"WSOpts","goType":"WSOptions","key":"ws-opts","nested":[{"goName":"Path","goType":"string","key":"path","required":false},{"goName":"Headers","goType":"map[string]string","key":"headers","required":false},{"goName":"MaxEarlyData","goType":"int","key":"max-early-data","required":false},{"goName":"EarlyDataHeaderName","goType":"string","key":"early-data-header-name","required":false},{"goName":"V2rayHttpUpgrade","goType":"bool","key":"v2ray-http-upgrade","required":false},{"goName":"V2rayHttpUpgradeFastOpen","goType":"bool","key":"v2ray-http-upgrade-fast-open","required":false}],"required":false},{"goName":"PacketAddr","goType":"bool","key":"packet-addr","required":false},{"goName":"XUDP","goType":"bool","key":"xudp","required":false},{"goName":"PacketEncoding","goType":"string","key":"packet-encoding","required":false},{"goName":"GlobalPadding","goType":"bool","key":"global-padding","required":false},{"goName":"AuthenticatedLength","goType":"bool","key":"authenticated-length","required":false},{"goName":"ClientFingerprint","goType":"string","key":"client-fingerprint","required":false}],"wireguard":[{"goName":"TFO","goType":"bool","key":"tfo","required":false},{"goName":"MPTCP","goType":"bool","key":"mptcp","required":false},{"goName":"Interface","goType":"string","key":"interface-name","required":false},{"goName":"RoutingMark","goType":"int","key":"routing-mark","required":false},{"goName":"IPVersion","goType":"C.DNSPrefer","key":"ip-version","required":false},{"goName":"DialerProxy","goType":"string","key":"dialer-proxy","required":false},{"goName":"Server","goType":"string","key":"server","required":false},{"goName":"Port","goType":"int","key":"port","required":false},{"goName":"PublicKey","goType":"string","key":"public-key","required":false},{"goName":"PreSharedKey","goType":"string","key":"pre-shared-key","required":false},{"goName":"Reserved","goType":"[]uint8","key":"reserved","required":false},{"goName":"AllowedIPs","goType":"[]string","key":"allowed-ips","required":false},{"goName":"Name","goType":"string","key":"name","required":true},{"goName":"Ip","goType":"string","key":"ip","required":false},{"goName":"Ipv6","goType":"string","key":"ipv6","required":false},{"goName":"PrivateKey","goType":"string","key":"private-key","required":true},{"goName":"Workers","goType":"int","key":"workers","required":false},{"goName":"MTU","goType":"int","key":"mtu","required":false},{"goName":"UDP","goType":"bool","key":"udp","required":false},{"goName":"PersistentKeepalive","goType":"int","key":"persistent-keepalive","required":false},{"goName":"IPStack","goType":"IPStackOption","key":"ip-stack","nested":[{"goName":"Mode","goType":"string","key":"mode","required":false},{"goName":"CongestionController","goType":"string","key":"congestion-controller","required":false}],"required":false},{"goName":"AmneziaWGOption","goType":"*AmneziaWGOption","key":"amnezia-wg-option","nested":[{"goName":"Version","goType":"int","key":"version","required":false},{"goName":"JC","goType":"int","key":"jc","required":false},{"goName":"JMin","goType":"int","key":"jmin","required":false},{"goName":"JMax","goType":"int","key":"jmax","required":false},{"goName":"S1","goType":"int","key":"s1","required":false},{"goName":"S2","goType":"int","key":"s2","required":false},{"goName":"S3","goType":"int","key":"s3","required":false},{"goName":"S4","goType":"int","key":"s4","required":false},{"goName":"H1","goType":"string","key":"h1","required":false},{"goName":"H2","goType":"string","key":"h2","required":false},{"goName":"H3","goType":"string","key":"h3","required":false},{"goName":"H4","goType":"string","key":"h4","required":false},{"goName":"I1","goType":"string","key":"i1","required":false},{"goName":"I2","goType":"string","key":"i2","required":false},{"goName":"I3","goType":"string","key":"i3","required":false},{"goName":"I4","goType":"string","key":"i4","required":false},{"goName":"I5","goType":"string","key":"i5","required":false},{"goName":"J1","goType":"string","key":"j1","required":false},{"goName":"J2","goType":"string","key":"j2","required":false},{"goName":"J3","goType":"string","key":"j3","required":false},{"goName":"Itime","goType":"int64","key":"itime","required":false},{"goName":"HeaderProtectionKey","goType":"string","key":"header-protection-key","required":false},{"goName":"ContentPaddingAddition","goType":"string","key":"content-padding-addition","required":false},{"goName":"RekeyAfterTime","goType":"string","key":"rekey-after-time","required":false},{"goName":"RekeyTimeout","goType":"string","key":"rekey-timeout","required":false},{"goName":"RejectAfterTime","goType":"string","key":"reject-after-time","required":false},{"goName":"KeepaliveTimeout","goType":"string","key":"keepalive-timeout","required":false},{"goName":"MaxHandshakeAttempts","goType":"string","key":"max-handshake-attempts","required":false},{"goName":"RandomTrailers","goType":"bool","key":"random-trailers","required":false},{"goName":"DisableCookies","goType":"bool","key":"disable-cookies","required":false}],"required":false},{"goName":"Peers","goType":"[]WireGuardPeerOption","key":"peers","nested":[{"goName":"Server","goType":"string","key":"server","required":false},{"goName":"Port","goType":"int","key":"port","required":false},{"goName":"PublicKey","goType":"string","key":"public-key","required":false},{"goName":"PreSharedKey","goType":"string","key":"pre-shared-key","required":false},{"goName":"Reserved","goType":"[]uint8","key":"reserved","required":false},{"goName":"AllowedIPs","goType":"[]string","key":"allowed-ips","required":false}],"required":false},{"goName":"RemoteDnsResolve","goType":"bool","key":"remote-dns-resolve","required":false},{"goName":"Dns","goType":"[]string","key":"dns","required":false},{"goName":"RefreshServerIPInterval","goType":"int","key":"refresh-server-ip-interval","required":false}],"zerotier":[{"goName":"TFO","goType":"bool","key":"tfo","required":false},{"goName":"MPTCP","goType":"bool","key":"mptcp","required":false},{"goName":"Interface","goType":"string","key":"interface-name","required":false},{"goName":"RoutingMark","goType":"int","key":"routing-mark","required":false},{"goName":"IPVersion","goType":"C.DNSPrefer","key":"ip-version","required":false},{"goName":"DialerProxy","goType":"string","key":"dialer-proxy","required":false},{"goName":"Name","goType":"string","key":"name","required":true},{"goName":"Network","goType":"string","key":"network","required":true},{"goName":"StateDir","goType":"string","key":"state-dir","required":false},{"goName":"IdentitySecret","goType":"string","key":"identity-secret","required":false},{"goName":"Planet","goType":"string","key":"planet","required":false},{"goName":"MTU","goType":"int","key":"mtu","required":false},{"goName":"IPStack","goType":"IPStackOption","key":"ip-stack","nested":[{"goName":"Mode","goType":"string","key":"mode","required":false},{"goName":"CongestionController","goType":"string","key":"congestion-controller","required":false}],"required":false},{"goName":"PhysicalMTU","goType":"int","key":"physical-mtu","required":false},{"goName":"UDP","goType":"bool","key":"udp","required":false},{"goName":"RemoteDnsResolve","goType":"bool","key":"remote-dns-resolve","required":false},{"goName":"Dns","goType":"[]string","key":"dns","required":false},{"goName":"LowBandwidth","goType":"bool","key":"low-bandwidth","required":false},{"goName":"EncryptedHello","goType":"bool","key":"encrypted-hello","required":false},{"goName":"PrimaryPort","goType":"int","key":"primary-port","required":false},{"goName":"SecondaryPort","goType":"int","key":"secondary-port","required":false},{"goName":"TCPFallbackMode","goType":"string","key":"tcp-fallback-mode","required":false},{"goName":"TCPFallbackRelay","goType":"string","key":"tcp-fallback-relay","required":false},{"goName":"Orbit","goType":"[]ZeroTierOrbitOption","key":"orbit","nested":[{"goName":"World","goType":"string","key":"world","required":true},{"goName":"Seed","goType":"string","key":"seed","required":true}],"required":false},{"goName":"RemoteTraceTarget","goType":"string","key":"remote-trace-target","required":false},{"goName":"RemoteTraceLevel","goType":"uint64","key":"remote-trace-level","required":false}]}"""#
}

enum ProxyConfigurationInspector {
     
     
     
    static func details(named name: String, yaml: String) -> ProxyProtocolDetails? {
        guard yaml.utf8.count > NodesInventoryProjection.wholeReadBytes,
              let candidates = ConfigurationSections.entries(mentioning: name, inSection: "proxies", of: yaml)
        else { return detailsByNodeName(yaml: yaml)[name] }
        for candidate in candidates {
            if let found = detailsByNodeName(yaml: candidate)[name] { return found }
        }
        return nil
    }

    static func detailsByNodeName(yaml: String) -> [String: ProxyProtocolDetails] {
        guard let parsed = ConfigTransforms.parsedRoot(forYAML: yaml) else { return [:] }
        return parsed.memo("proxies.protocolDetails") { detailsByNodeName(root: parsed.root) }
    }

    static func detailsByNodeName(root: [String: Any]) -> [String: ProxyProtocolDetails] {
        guard let proxies = root["proxies"] as? [[String: Any]] else { return [:] }
         
         
         
         
         
        return Dictionary(proxies.compactMap { mapping -> (String, ProxyProtocolDetails)? in
            guard let name = mapping["name"] as? String,
                  !name.isEmpty,
                  let details = ProxyProtocolCatalog.details(for: mapping) else { return nil }
            return (name, details)
        }, uniquingKeysWith: { first, _ in first })
    }

    static func activeDetails() -> [String: ProxyProtocolDetails] {


         
         
        guard let yaml = ActiveConfigurationText.current() else { return [:] }
        return details(activeText: yaml) { ActiveSourceText.current() }
    }

     
     
     
     
     
     
    static func details(
        activeText: String,
        source: () -> String?
    ) -> [String: ProxyProtocolDetails] {
        let own = detailsByNodeName(yaml: activeText)
        guard own.isEmpty, ConfigTransforms.nodeLibraryPath(in: activeText) != nil,
              let text = source(), text.utf8.count <= NodesInventoryProjection.wholeReadBytes
        else { return own }
        return detailsByNodeName(yaml: text)
    }
}
