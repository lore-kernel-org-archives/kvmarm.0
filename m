Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797357163;
	b=xNKib7wb3CBvKJtC9EIdC0wrdZnvB8lZCm5lKVK6W6DjD6+Tr/aj5y3Cu4m8rB6yTFX4
	 fvamVqH/WP8wJtue1I6YJfiIFeOyX8kDwjJeskQQTYUImXRKrmOw5Dr/TUgCpga0GaBsm
	 wjvYc7Wdlw8mJ9LPsfK3kzyk0SC8kSRZLDdi9vqhtju1ksYiFPLI7T13nmBUNEIhn7Lqa
	 hCqQkGUjpY/LgvmFKFwgnqn0dKzyuWXKPFR5Mqe0tvm9FI1CfxfFGJugaNiixChor1nYe
	 P/9ldxZf6Ix2progz0T5RE39IqcV1plQVu7fat7c7wEJl4Y0fg10ms6BKMrpIjzfGzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797357163;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IgpWRwe424FPAPWLat0bE0yKt+91UGXIhDS5JQD+I4s=;
	b=g/j7OMoHM88ilXXI+TVyeszvyv3ctMEUhy5oGoeHIIPXIHWL8ih2ujx5e8+mXlOAgzFx
	 vICKMUezdKK4YzfvEVnpL/U2uj8t9tncS2s0t/7WH8GYJPdhoILGEbNQ0wruSoSTu1dIH
	 WxWiSnf5Z/FMRI7NF9mYAERS9WoZPWlSKZSRvqK6nBeCXK8bhosfqzuuAgzyfJEJzcDIB
	 6NrPCvHpx34WUnNFDcLtPxK8fgWysNXcWC9cCjwplb79DYzl5BM/2KoG/g9SiihB4rF5D
	 7A2IAdE1ROBQdurPgmwdV3g1TO0qwglZD7I75Pjp/dEeLj6abmwfkOhueAw7HZHmfcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.com;
	spf=pass smtp.mailfrom=fastmail.com;
	dkim=pass header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm1 header.b=FL+Y3Iov;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=IkmjUp0d;
	arc=none smtp.remote-ip=103.168.172.154
Received: from fhigh-a3-smtp.messagingengine.com (fhigh-a3-smtp.messagingengine.com [103.168.172.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 838C9606A33B
	for <kvmarm@lists.linux.dev>; Tue, 15 Dec 2026 17:52:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 838C9606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm1 header.b=FL+Y3Iov;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=IkmjUp0d
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 9790A140019A
	for <kvmarm@lists.linux.dev>; Tue, 15 Dec 2026 12:52:41 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-06.internal (MEProxy); Tue, 15 Dec 2026 12:52:41 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.com; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to; s=fm1; t=1797357161; x=1797443561; bh=IgpWRwe424FPAPWLat0bE
	0yKt+91UGXIhDS5JQD+I4s=; b=FL+Y3IovwLVlsgZXLeQy2gN9AtqpAt+U4Wh3c
	TqVD+sU6cp4L//6+fvpn8WonVxt58ter7RO5B7btL3kfsYCI3Xdh7mv7gxB2pjOo
	CV2LC0g/DRWc8tWYkX51tt6WcYeR9wYi1gzRTI+WNS/n/keA/eHHAioYGKm/G8zt
	dn6vOhcaJ0o2x0RST5yQqCOfMik11UbXVOxWA2FkjxWURSJ5ZH7JVCazwvBIGI6G
	RfMbJYz7ZC4ieFWn5Rus3FjsZ5GbzPX5SpjDAHJw7VdWakOwhessz2spSoA8eVYH
	m1PZYyTOmH2onsmF1PnEZD96s6uI7DxySfkB0ObfOaumFTUVg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797357161; x=1797443561; bh=IgpWRwe424FPAPWLat0bE0yKt+91UGXIhDS
	5JQD+I4s=; b=IkmjUp0dDOcFjqk7rw52xgR+L8VXqMlw7XYl/UZkK5lZYQ3mv4l
	QkrY6b2Zp51UH/D6/ez/Zj56X9BDn27ecLt/WKVaC88mjcVctAC6mXyWWCemr5jd
	LdRO2jEQAtxhQ4yJEgT6nRZ3bI8oFjbTQ9t0tbFN88xN+9S3feiskNqL7VvjSCWJ
	16IfETGwaOPnO9LI3tzNhjIOYU+VgB4WtCxSymE+LYpYZ1yGMQsv5L9p7tBdgVt8
	y7Fpz8XvrXyjiSIS4BUKwDhNG1FPPdkwku4FnKBZnwWym6dPdvfYjlSlakkugRt9
	aWDuDEA5Joz22kzfdzIGX80OKs7HpPnNsAw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797357161; d=fastmail.com;
	mf=PGJhcmFudEBmYXN0bWFpbC5jb20+;
	rt=PGt2bWFybUBsaXN0cy5saW51eC5kZXY+;
	s=fm1:rsa-sha256:ghdYCH1AwnFEfbnAozWGe2rJVDBB9TN4lLvsWSSau9SHHMg
	eOsGu25srF3hj4U1f0hxvPrXIFcUP2A1gwXRelhmr1Gvwta7cCbYsUnWIFpPugXT
	VnZI/n7FPxrzuueORo1vXiJjdhZi+xXYhHm+UbQSlMNGKmHb4gQWP86mMeznl2M5
	OLXP5D8E/tQ6dyhrU3DlmM8gEwL4p9NzSv1qhxHPMGMNjWJMic22eGFlUPNS2E+z
	BWUODYC9rQ9OgSPYoRr75h615aqD6q1yALz4DOdCh5s56oK6HeHMcjneoidYvZqj
	QDP3Ik6v4ZVbV5ih73kxQf+IDhSRVED/dK79vOg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:xJVc9UFkbmwhmEyjM5Iv5Rwsmu9oI1M52P7iS3Zl3xE=:fv9Kyhdere0sg9U7Bk4TF7SkFvd2mYeDzRtGz3mHkxU=;
X-ME-Sender: <xms:aH4ha_p_TMYRFXlTprZYf2pMu3wVPaQb9yod5_J7wHmU89mhYNEguA>
    <xme:aH4haxzrAxv63ZuH5ZVeZiUAyRdpKI-khvNviMasDqjwyBO2Wnh8-jAs00EryAKUX
    MI46XN-fI5xhOfDu7xfQgPoVZV2BuLwn6WG7izqr-KWbCkQ-6kl2wrm>
X-ME-Received: <xmr:aH4ha7tQT9VdOWr3tP3qcjBm4yAM6R6Uc6qHYYcVg4g3QeimiekPz5c>
X-ME-Proxy-Cause: dmFkZTE9kGT8uMhE5edi87s44aZePFqhIt0R3RsAF+Wiv++Qevka/ylyiSeH2ctsMq9rKt
    tCdDp2l8yrwHY5yVkjf589IpgEg29YR4krctGOLH4c9mh6sX3s+hN+lcJB6KAGXHJyy47/
    TDPYtIJNEj692UcGQuSFxF6baiDAVyUZbhGnWN+DPyuRmxUM/mMrNa0VysY35aQoYS1EPg
    YeQmxvhXQUF2Qk2Kg0rocn3/P+Y4/8Osdnk/tZOhQokXtNizffq2SnOHVhr+wcpwhW5H51
    DAW4uQec9fF2FuijPr1k4fTNmHIrlnVcgqTAb3W47Vsk2UnAOlC45wNaKlQ+CLyK9Qs2W2
    5yvCHd2/lsIu0nJ7f+H9eEdl6ON+n8oMQhVnlfHAJTELGTP0wxSj+vJJutZ0FICUlvD0Q+
    VSnNkRkqq4WH1KqJBiu3j0cZJ+oSBGBhR73cqXjCbNekUVg4gulN3/WzRYQvhx+0GQJfaJ
    7TVdEJ4IumzJ0t8lVdSl/LM25YrxDcatJP1XifRkAxAQIRrBhFyEdwnxJKwsHunB/RIPtJ
    n2Ep405lO99oo+p4yhNw44HwxYuCjZ+IJqRDh4spDsGMiNbjY/55fk9HbbENHxY4lZmesO
    f9vaELUBoyxmEwlRET3w2B5PFlKP1wbbQ+sosel5ZkqJOB8YPBB2c35B0K6Q
X-ME-Proxy: <xmx:aH4hay3gG_4H7Ik2uWElpcvH37d8JF3nOT-Tc4__YA9ATCoOX41tag>
    <xmx:aH4ha7ACs2lz69XK1c6D5I4I-TGaU2-kBDH86VU6zQ8T6FT_gE0kEw>
    <xmx:aH4ha4DkT1XdRPn4xyEdvWfhzo_xB1f3GpN7DRXBEBN2IcquJfYQ8A>
    <xmx:aH4ha0lVOVn3wU06zZHiLhGAV6xzjcGmtV0GbBAjE-Uld-FQQMkgmA>
    <xmx:aX4ha12XK5W48yHwncNJthLxbgEBYlarCmXgsbSBZ561R6FZkXlBv549>
Feedback-ID: i9dce4b48:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 15 Dec 2026 12:52:38 -0500 (EST)
From: Baran Tuna <barant@fastmail.com>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>
Cc: linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev
Subject: [PATCH] KVM: arm64: Use %pe to log PMU event creation failures
Date: Tue, 15 Dec 2026 20:52:33 +0300
Message-ID: <5a7b28235f9cf774bad4833ece568890a6669518.1797357043.git.barant@fastmail.com>
X-Mailer: git-send-email 2.56.1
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

When perf_event_create_kernel_counter() fails, KVM logs the numeric
errno extracted from the error pointer. Use %pe and pass the error
pointer directly so the log shows a symbolic errno such as -ENOMEM
when available.

Found by Coccinelle using scripts/coccinelle/misc/ptr_err_to_pe.cocci

Signed-off-by: Baran Tuna <barant@fastmail.com>
---
 arch/arm64/kvm/pmu-emul.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/arch/arm64/kvm/pmu-emul.c b/arch/arm64/kvm/pmu-emul.c
index 388a6244e7b2..57ed8d7be5cc 100644
--- a/arch/arm64/kvm/pmu-emul.c
+++ b/arch/arm64/kvm/pmu-emul.c
@@ -744,8 +744,7 @@ static void kvm_pmu_create_perf_event(struct kvm_pmc *pmc)
 						 kvm_pmu_perf_overflow, pmc);
 
 	if (IS_ERR(event)) {
-		pr_err_once("kvm: pmu event creation failed %ld\n",
-			    PTR_ERR(event));
+		pr_err_once("kvm: pmu event creation failed %pe\n", event);
 		return;
 	}
 

base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.56.1

