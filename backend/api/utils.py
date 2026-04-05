def wrap_response(message):
    return {
        "meta": {"status": "ok"},
        "payload": {
            "content": message
        }
    }
