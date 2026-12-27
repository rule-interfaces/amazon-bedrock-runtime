#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_BedrockRuntime_Types
    import Benchmark
    import Byte
    import Coder
    import HTTP
    import HTTP_Router
    import HTTP_Router_Interface
    import IETF_RFC_3339
    import IETF_RFC_9110
    import JSON
    import Testing

    extension Allocations {
        @Test
        func `Failure of a call`() {
            Self.record("Amazon.BedrockRuntime.Failure.unreachable(_:)", expected: 0) {
                Benchmark.consume(Amazon.BedrockRuntime.Failure.unreachable(HTTP.Router.Error.mismatch))
            }
            Self.record("Amazon.BedrockRuntime.Failure.unreadable(_:)", expected: 0) {
                Benchmark.consume(Amazon.BedrockRuntime.Failure.unreadable(.mismatch))
            }
        }

        @Test
        func `Refusal without a document`() {
            let refusal = Amazon.BedrockRuntime.Failure.refusal
            let refused = Amazon.BedrockRuntime.Failure.refused(.badRequest, reason: nil)
            Self.record("Amazon.BedrockRuntime.Failure.Refusal.parse(_:)", expected: 0) {
                var response = HTTP.Router.Response(status: .badRequest)
                do throws(HTTP.Router.Error) { Benchmark.consume(try refusal.parse(&response)) } catch {}
            }
            Self.record("Amazon.BedrockRuntime.Failure.Refusal.serialize(_:into:)", expected: 0) {
                var response = HTTP.Router.Response(status: .ok)
                do throws(HTTP.Router.Error) { try refusal.serialize(refused, into: &response) } catch {}
                Benchmark.consume(response)
            }
        }

        @Test
        func `Addresses of a region`() {
            Self.record("Amazon.BedrockRuntime.origin(region:)", expected: 2) { Benchmark.consume(Amazon.BedrockRuntime.origin(region: "eu-west-1")) }
            Self.record("Amazon.BedrockRuntime.dualStackOrigin(region:)", expected: 2) {
                Benchmark.consume(Amazon.BedrockRuntime.dualStackOrigin(region: "eu-west-1"))
            }
            Self.record("Amazon.BedrockRuntime.fipsOrigin(region:)", expected: 3) { Benchmark.consume(Amazon.BedrockRuntime.fipsOrigin(region: "eu-west-1")) }
            Self.record("Amazon.BedrockRuntime.fipsDualStackOrigin(region:)", expected: 2) {
                Benchmark.consume(Amazon.BedrockRuntime.fipsDualStackOrigin(region: "eu-west-1"))
            }
        }

        @Test
        func `Mirrors of a reply that hide a value`() {
            let submitted = Coder.Text<IETF.RFC.`3339`.DateTime>(text: "2026-12-27T00:00:00Z")
            let output = Amazon.BedrockRuntime.AsyncInvokeOutputDataConfig.s3OutputDataConfig(.init(s3Uri: "s3://bucket"))
            let summary = Amazon.BedrockRuntime.AsyncInvokeSummary(invocationArn: "a", modelArn: "m", submitTime: submitted, outputDataConfig: output)
            let reply = Amazon.BedrockRuntime.GetAsyncInvokeResponse(
                invocationArn: "a",
                modelArn: "m",
                status: .completed,
                submitTime: submitted,
                outputDataConfig: output
            )
            Self.record("Amazon.BedrockRuntime.AsyncInvokeSummary.customMirror", expected: 8) { Benchmark.consume(summary.customMirror) }
            Self.record("Amazon.BedrockRuntime.GetAsyncInvokeResponse.customMirror", expected: 8) { Benchmark.consume(reply.customMirror) }
        }

        @Test
        func `A choice read from its text`() {
            let content = "{\"chunk\":{}}".utf8.map(Byte.init(bitPattern:))
            Self.record("Amazon.BedrockRuntime.Alternatives.parse(_:)", expected: 6) {
                do throws(JSON.Error) { Benchmark.consume(try Amazon.BedrockRuntime.ResponseStream.coder.parse(content.span)) } catch {}
            }
        }
    }
#endif
