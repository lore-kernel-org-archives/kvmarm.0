Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796731761;
	b=OHZbyIderdTKee+VvYBr8YJ0d7/MrpBPW+RDJwIbWygLLcUGCkvxmmOrNt6eXIvYu5zP
	 0V/4UJoypVbVw3USybanljlm0S1QnSDeDLo/tnhLuDKrr6Sub/kHaw5ppl//+YCOc2WOC
	 qb33uFrmeiLNUHpo+zdP83AvN301GuJOJPR+NPIN9OBOCHHXw4e+jqz7ckoDfbWYO0iKM
	 TwCmbHCJXkrA36DqmBghwovmBIUljKM9w40ef67dCIblQNky3RSWpn8pOmB3qVaH0zfYd
	 Qx0QtvcL2youKPJXP5RhDNg31bG/Q7U0TX8ylSQAVlnPMGU3q/rvIZhAjyYppPuTSUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796731761;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=x6uJUS+NE68KVlvdSWY5NgqtuoBQisGAnEr/ETYRISs=;
	b=KX2Tpt59LjZVCxa82j9tr7k9UXd3hNLH4XLphJkaQ/BZASaH5h41Oirrwi0VDB34kRUt
	 S4NZTYo4wlRRF92GmJ2PGVXfzkrHY1DQwpX+dCQ4jxxBVvYqToqu5KHohpqyHo64foiay
	 2dccJR7qq88xMHlH+pEpP9S2O3I6mCBQq46+hTUGYJI/bUXwjDNxK102V70PTkZsdmLGw
	 ihnjcRDNRO60PVOgiQ3zvTApJkLgZCEgLmxjjqZoHddd2qDAREpFZ8ECuRvKIOQUiJfH9
	 AnEdiAT6Hw/bqzh8G4Zi7FDe0+2d5m6vKesp6uJDwX6S5ULAOL4zw/gxxiSgE2d6I0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r+V8fIOE;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DF73606A69B
	for <kvmarm@lists.linux.dev>; Tue,  8 Dec 2026 12:09:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DF73606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r+V8fIOE
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-48dee593f18so4423424f8f.3
        for <kvmarm@lists.linux.dev>; Tue, 08 Dec 2026 04:09:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796731759; x=1797336559; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=x6uJUS+NE68KVlvdSWY5NgqtuoBQisGAnEr/ETYRISs=;
        b=r+V8fIOEj5ljgfZyBYVwH7assEWY6Qv42MlOkfCAKY15Rgd4vPq3Yhm7ypE0xsK2o8
         Z9usB6/aSzXz7b9g3fVPiOkKR6MjGzNIGZ/RKekekyCcoOQ0pLTh3Krwi0cwOBu8TJwP
         HPAsRNbUgpt+4lnGFeBPMY6verGyZklHfJGYTnkplrInCaBYg3iTydA5WZMhsUu3pDM9
         XJApFBqoS5mwd9iD8tyT1AahtvIrPlzLzBhQzua1anC5eFf934vJOUbP7bAY4LG60kpR
         oaViDfsRkLvCmURSsEn3GSuBxtPPYloAKe9g4bvsTGE0hTkJInLzHnEr0DbTJDoOUsFd
         Rq2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796731759; x=1797336559;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x6uJUS+NE68KVlvdSWY5NgqtuoBQisGAnEr/ETYRISs=;
        b=whzMle2FRMuMUwBfWUg0hGtjXgljtqy0kHbw59G2jkMLfPKd9Yhp5ZCmHluv5RRWdo
         mghDNAQEJaeksFZImCbSogKbhF0h3VQ3EHtlpHjF/s6/uVNTPIShsE3dbvpPywjsi224
         Fw30YLea+ZvaxJ7o0F//a0brUq4j+8sgL4uRY8lyb/O+0j90e4OSQCszQBuciyS88P6P
         nG5kHJsMeOJvedNlgcpJ7uNLwQaFGe8VOV+qMhxaexwysLDda1Nk+yY+uwLNu6IsR0K4
         zDe1wo4sz50bEIf5gdW4+d95/0HRgZanJ0VMnZwHqkwdOduSO6k2yl0BCwHORg+m5VEx
         3mEw==
X-Forwarded-Encrypted: i=1; AL+hErHz3GdpwLh+pCfLGlPQ6g0pK7vhKinYJPcCCf6oHlcgT7AjzHMqg2jF2wFU1Ixs+BX91dBCono=@lists.linux.dev
X-Gm-Message-State: AB4q+uGhqDbafUFw4UAsvk9FxaqUUh+a3gtG5kSPfhsWb8Q4clBo+Lz5
	O6nbjibaXDU1+SyDP+aA0CVEYFqdv/ju0yWJdhrfayW/ZshqU3qB/s/i
X-Gm-Gg: AZFdTZfIkwL7IsxKCsI7AgApx1bhcskBiZuDz2+DmO/BC87Fip0DrMgJz/BSsDop71y
	6rc2sE+sk9LSwCA809dVp8UaWAwbovcy29IBO0ZzUeyH9Z2tCQu3VhPJkW7gS9bSfNAOANE/0VK
	QgaIBhqRDp//2Cwief9fmKprCOzhlKl++wPshS2M9YlBUWn1GNjiW/axhgZuy2oyECh2zLsJAmy
	WyOuyPvpmTaiCW8I4QHAlAJVMb0ma03ZEZkw65251LCwU/CBVASDXPnRNoNsaXHBqmmOrvepQa2
	ORcfc0EYBeFHwGh7s3hJOcEz9AKnfHXwnxUfxsx1rzsF18rXZVVPWDoGmYGd9E9UQRu1jRVc/5A
	No+8aIvY1jKcC49R1SkAS5FTYWEUBnPKu4+2O+JMdGaDouMwSb6bxcc3Os3O13PPeA2xOebu6Yz
	vuSjdRrYvplaWzoJpT54wOh/YDj/gWMHkApGG3/MrokzfVnpjqXne/F07ei6uLSb4q3ZapwB9US
	vLFGauh0ix8lIclymxVrNx6DxK1at8dVoVIYoCYfpB3C5ZFruQMTbG6chWLRnjMhNIt4uE1xHC2
	esk7S/sYQFLBK9bMxRU7r7qAEZffuip1nNhKOARJGeFdOlo6mP9DzVXgoMS9BQMaqiXOMKiyFCw
	Y6ugiig==
X-Received: by 2002:adf:e183:0:b0:4a7:9630:7b5a with SMTP id ffacd0b85a97d-4d1ec6343admr26390242f8f.47.1796731758475;
        Tue, 08 Dec 2026 04:09:18 -0800 (PST)
Received: from andreayoga.localdomain ([195.96.200.116])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ace7csm28325402f8f.14.2026.12.08.04.09.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 04:09:18 -0800 (PST)
From: Andrea Parri <parri.andrea@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Vincent Donnefort <vdonnefort@google.com>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	kvmarm@lists.linux.dev
Subject: [PATCH v2] tracing: Fix simple_ring_buffer writer moving onto the reader page
Date: Tue,  8 Dec 2026 13:09:14 +0100
Message-ID: <20261208120915.178328-1-parri.andrea@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

When the page after the tail is the head, simple_rb_move_tail() moves
the HEAD flag past it with a cmpxchg() on tail->link.next.  If
simple_ring_buffer_swap_reader_page() swaps that page out first, the
cmpxchg() fails and the writer moves onto the page anyway, although it
is now the reader page:

  CPU 1 (writer)                    CPU 0 (reader)
  simple_rb_move_tail()             simple_ring_buffer_swap_reader_page()
    new_tail = B  (A->next == B|HEAD)
                                      cmpxchg(A->next, B|HEAD, R)
                                      reader_page = B
    cmpxchg(A->next) fails
    simple_bpage_reset(B)
    tail_page = B

The writer then overwrites the page being read and, after it, unread
pages without counting them in overrun.  These events are lost without
a "[LOST n EVENTS]" notice, and once the buffer is drained a trace_pipe
reader spins in trace_pipe_read() and cannot be killed.

When the cmpxchg() fails, read tail->link.next again: after the swap it
points to the previous reader page, which the reader is done with.

Reproduced and tested with remote_test.  The bug was found with the help
of an LLM, which was also used to write the fix, the changelog and the
tests.

Fixes: 34e5b958bdad ("tracing: Introduce simple_ring_buffer")
Cc: stable@vger.kernel.org # 7.1.x: 2a6d7231c79e: ring-buffer: Skip remote reader page swap when on tail
Cc: stable@vger.kernel.org # 7.1.x
Signed-off-by: Andrea Parri <parri.andrea@gmail.com>
---
v2: Shorten the changelog; drop the herd7 test and the reproducer from
    the notes (Vincent).
v1: https://lore.kernel.org/r/20261204164610.37936-1-parri.andrea@gmail.com

 kernel/trace/simple_ring_buffer.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/kernel/trace/simple_ring_buffer.c b/kernel/trace/simple_ring_buffer.c
index 2dddaef638dc6..f7ec0b9a2df92 100644
--- a/kernel/trace/simple_ring_buffer.c
+++ b/kernel/trace/simple_ring_buffer.c
@@ -200,6 +200,9 @@ static struct simple_buffer_page *simple_rb_move_tail(struct simple_rb_per_cpu *
 
 		simple_bpage_set_head_link(new_tail);
 		simple_bpage_set_normal_link(tail);
+	} else {
+		/* new_tail may have been swapped out by the reader */
+		new_tail = simple_bpage_from_link(READ_ONCE(tail->link.next));
 	}
 
 	simple_bpage_reset(new_tail);
-- 
2.53.0

