puts "Seeding protocols and RFCs..."

Rfc.destroy_all
Protocol.destroy_all

# ─── UDP Protocol ────────────────────────────────────────────

udp = Protocol.create!(
  name: "UDP",
  slug: "udp",
  description: "The User Datagram Protocol (UDP) is one of the core transport protocols of the Internet. " \
               "UDP provides a simple, connectionless, unreliable datagram service. It is defined in RFC 768 (1980) " \
               "and has been extended over the decades with guidelines, lightweight variants, and options."
)

[
  { number: 768,  title: "User Datagram Protocol",
    year: 1980, status: "Internet Standard",
    description: "The original specification of UDP, defining the core connectionless transport protocol that provides " \
                 "a minimal message-passing service built on top of IP. Defines the 8-byte header format with source port, " \
                 "destination port, length, and checksum fields." },
  { number: 1122, title: "Requirements for Internet Hosts - Communication Layers",
    year: 1989, status: "Internet Standard",
    description: "Specifies requirements for Internet host software, including detailed requirements for the UDP layer. " \
                 "Clarifies how hosts must implement UDP including checksum handling, port demultiplexing, and error reporting." },
  { number: 3828, title: "The Lightweight User Datagram Protocol (UDP-Lite)",
    year: 2004, status: "Proposed Standard",
    description: "Defines UDP-Lite, a variant of UDP that allows partially damaged payloads to be delivered to the application " \
                 "rather than being discarded. Useful for real-time multimedia applications where partial data is better than no data." },
  { number: 6935, title: "IPv6 and UDP Checksums for Tunneled Packets",
    year: 2013, status: "Proposed Standard",
    description: "Updates RFC 2460 to allow UDP with a zero checksum over IPv6 for specific tunnel protocols where the " \
                 "inner packet already provides integrity protection." },
  { number: 6936, title: "Applicability Statement for the Use of IPv6 UDP Datagrams with Zero Checksums",
    year: 2013, status: "Proposed Standard",
    description: "Provides guidance on when it is safe and appropriate to use IPv6 UDP with zero checksums, " \
                 "complementing RFC 6935 with detailed applicability analysis." },
  { number: 8085, title: "UDP Usage Guidelines",
    year: 2017, status: "BCP",
    description: "Best Current Practice document providing guidelines for application designers on the safe use of UDP. " \
                 "Covers congestion control, message size, reliability, checksums, middlebox traversal, and security considerations." },
  { number: 8304, title: "Transport Features of the User Datagram Protocol (UDP) and Lightweight UDP (UDP-Lite)",
    year: 2018, status: "Informational",
    description: "Provides an informational overview of the transport features available in UDP and UDP-Lite, " \
                 "cataloging the services each protocol variant offers to applications." },
  { number: 8899, title: "Packetization Layer Path MTU Discovery for Datagram Transports",
    year: 2020, status: "Proposed Standard",
    description: "Defines Datagram Packetization Layer Path MTU Discovery (DPLPMTUD), a robust method for " \
                 "datagram transports including UDP to discover the maximum transmission unit along a network path." },
  { number: 9868, title: "Transport Options for UDP",
    year: 2025, status: "Proposed Standard",
    description: "Defines a mechanism for including transport-layer options in UDP packets, extending the protocol " \
                 "with new capabilities while maintaining backward compatibility with existing UDP implementations." },
  { number: 9869, title: "Datagram PLPMTUD for UDP Options",
    year: 2025, status: "Proposed Standard",
    description: "Extends DPLPMTUD (RFC 8899) to work with UDP Options (RFC 9868), enabling path MTU discovery " \
                 "for UDP packets that carry transport options." }
].each { |attrs| udp.rfcs.create!(attrs) }

# ─── QUIC Protocol ───────────────────────────────────────────

quic = Protocol.create!(
  name: "QUIC",
  slug: "quic",
  description: "QUIC is a general-purpose, encrypted, multiplexed transport protocol built on UDP. " \
               "Originally developed by Google and standardized by the IETF, QUIC provides the transport for HTTP/3 " \
               "and offers built-in TLS 1.3 encryption, stream multiplexing without head-of-line blocking, and connection migration."
)

[
  { number: 8999, title: "Version-Independent Properties of QUIC",
    year: 2021, status: "Proposed Standard",
    description: "Defines the properties of the QUIC transport protocol that are common across all versions, " \
                 "providing a stable foundation that version-specific documents can build upon." },
  { number: 9000, title: "QUIC: A UDP-Based Multiplexed and Secure Transport",
    year: 2021, status: "Proposed Standard",
    description: "The core QUIC transport specification. Defines the connection lifecycle, stream multiplexing, " \
                 "flow control, connection migration, and the overall packet and frame format for QUIC version 1." },
  { number: 9001, title: "Using TLS to Secure QUIC",
    year: 2021, status: "Proposed Standard",
    description: "Describes how TLS 1.3 is integrated into QUIC to provide cryptographic handshake, " \
                 "key establishment, and ongoing encryption for all QUIC traffic." },
  { number: 9002, title: "QUIC Loss Detection and Congestion Control",
    year: 2021, status: "Proposed Standard",
    description: "Specifies the loss detection and congestion control mechanisms for QUIC, including " \
                 "acknowledgment processing, probe timeout, and a NewReno-based congestion controller." },
  { number: 9114, title: "HTTP/3",
    year: 2022, status: "Proposed Standard",
    description: "Defines HTTP/3, the mapping of HTTP semantics over QUIC. Replaces TCP+TLS as the transport " \
                 "for HTTP, eliminating head-of-line blocking and enabling faster connection establishment." },
  { number: 9204, title: "QPACK: Field Compression for HTTP/3",
    year: 2022, status: "Proposed Standard",
    description: "Defines QPACK, the header compression format for HTTP/3. Designed to work with QUIC's " \
                 "out-of-order delivery while providing compression efficiency comparable to HPACK." },
  { number: 9221, title: "An Unreliable Datagram Extension to QUIC",
    year: 2022, status: "Proposed Standard",
    description: "Extends QUIC with an unreliable datagram frame type, allowing applications to send data " \
                 "that does not require reliable or ordered delivery while benefiting from QUIC's encryption and congestion control." },
  { number: 9250, title: "DNS over Dedicated QUIC Connections",
    year: 2022, status: "Proposed Standard",
    description: "Defines how DNS queries and responses can be sent over dedicated QUIC connections (DoQ), " \
                 "providing encryption, authentication, and potentially lower latency than DNS over TCP/TLS." },
  { number: 9287, title: "Greasing the QUIC Bit",
    year: 2022, status: "Proposed Standard",
    description: "Describes a method for endpoints to vary the fixed bit in the QUIC header to prevent " \
                 "middlebox ossification and ensure future extensibility of the protocol." },
  { number: 9308, title: "Applicability of the QUIC Transport Protocol",
    year: 2022, status: "Informational",
    description: "Provides guidance on the applicability of QUIC, discussing deployment considerations, " \
                 "use cases, and the relationship between QUIC and other transport protocols." },
  { number: 9312, title: "Manageability of the QUIC Transport Protocol",
    year: 2022, status: "Informational",
    description: "Discusses the manageability aspects of QUIC, including how network operators can observe, " \
                 "manage, and troubleshoot QUIC traffic despite its pervasive encryption." },
  { number: 9368, title: "Compatible Version Negotiation for QUIC",
    year: 2023, status: "Proposed Standard",
    description: "Defines a version negotiation mechanism for QUIC that allows endpoints to negotiate " \
                 "a mutually supported version without incurring an additional round trip." },
  { number: 9369, title: "QUIC Version 2",
    year: 2023, status: "Proposed Standard",
    description: "Defines QUIC version 2, which is intentionally very similar to version 1. Its primary purpose " \
                 "is to exercise version negotiation mechanisms and prevent ossification of version 1 fields." },
  { number: 9443, title: "Multiplexing Scheme Updates for QUIC",
    year: 2023, status: "Proposed Standard",
    description: "Updates the multiplexing scheme used to distinguish QUIC packets from other protocols " \
                 "sharing the same UDP port, such as STUN and DTLS." }
].each { |attrs| quic.rfcs.create!(attrs) }

puts "Seeded #{Protocol.count} protocols with #{Rfc.count} RFCs."
