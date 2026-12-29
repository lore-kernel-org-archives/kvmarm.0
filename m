Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.26.1.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798543245;
	b=fqksfU5lZyglm2lXWJDS27eT90Ykc7P37EbKIMuZICL8U2bGw4gCnUpfTed4bleMSGlr
	 f4/tnUViX0OFhS+Fkcyfnsi0DpQDdPy2woje2btIWELZ8dfnBxbVch6eI7r406wXnO9T3
	 yiWhFqtfXdwSEwttUC9L0xdL76nBKCLDuEdcZkWmqTQUM+/Whz5+HOgyG5kutkYl2q2Ri
	 YkJARdyz3MYVIclTbsqe+2VsMeSoEOqgD57otZ0iXp5f5YEtiVsVHzDU8aIbX5Kgs4weV
	 pcBz3H1fsp0W3KexWtStxmEXUHs0DOjeDTCt0Nk39O8TA1A1fVN0HSQwZttGOJimtKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798543245;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=FHPoDvEn1ec27NA7f6hoB6AdbeSgBZ2t5/LtQnPekYk=;
	b=KYirZy6JkrkLW0NS6wdBqJWMHJ55odzwwA4ZfVxGJUhHam49FprNkXxS+Kric8oyRiMi
	 5zJgZ/7BkXC6GDLmDWBVo2w6X5FY6z1YjxB3gA8BPoYbnYnFXNhUx6GlDWMoYXytbDd8f
	 d6M8SgJjfcqoXFIIInkI/EF6E7uzd2/qr0fPhidtEeqRu62anIl0RQKZL3tvWXhZXO2yD
	 pWi5jRBEMlk6r2Y7m/2rxFpc9UCEcI91eeHPnMi/4liu2E5c00NQnhh6VhInjDh92HnaF
	 vUcnPf8oCOXzdp2KNAQ3hFbzqcdtjng90tpxTg0QzCscZMTd/OPXL+zqJUNIG/sopvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.de;
	spf=pass smtp.mailfrom=amazon.de;
	dkim=pass header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=qgYEhmGK;
	arc=none smtp.remote-ip=52.26.1.71
Received: from pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.26.1.71])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FB40606A31F
	for <kvmarm@lists.linux.dev>; Tue, 29 Dec 2026 11:20:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FB40606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=qgYEhmGK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1798543244; x=1830079244;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=FHPoDvEn1ec27NA7f6hoB6AdbeSgBZ2t5/LtQnPekYk=;
  b=qgYEhmGKa/CJJfVDRXe11n4jBYxDBgiJNXEOe9sQcBsy0SeKqKM0E1iY
   113sv1FNvWvgJmkSrgBotYR/Bke9KlZydW9tggP6GM5U6sSipR1M02Xjm
   +a7rGsFykITfVA2MvJHIK9glyjZCtoSAWNqb/g4TK4G1XdCZg/c/SGRFe
   Uy7rFjmV6FA53Hb4EXq3U+c0fjWJVyKzPtd2qzWLbXIGCA4cJVwJCl4fT
   3jVkAnt0KHsH5Z6OB+jRmxrSsTUS4Jo6sreJeSQbL1dSwzjzD43ZldyVw
   YQb/0CU5dJskBcKT1TQG86KpvKpa5oBbI+Cljx+6uX9cbxCWuLp7GvqRe
   g==;
X-CSE-ConnectionGUID: kS8OvQYySzO473HPmBzWIw==
X-CSE-MsgGUID: R6oaGZPzQPmqGvgHmQsI9g==
X-IronPort-AV: E=Sophos;i="6.29,133,1794873600"; 
   d="scan'208";a="38415479"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 11:20:44 +0000
Received: from EX19MTAUWC001.ant.amazon.com [205.251.233.53:19301]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.45.7:2525] with esmtp (Farcaster)
 id 4367a677-7117-499a-ab10-6a0ca141bcda; Tue, 29 Dec 2026 11:20:43 +0000 (UTC)
X-Farcaster-Flow-ID: 4367a677-7117-499a-ab10-6a0ca141bcda
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC001.ant.amazon.com (10.250.64.174) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Tue, 29 Dec 2026 11:20:43 +0000
Received: from dev-dsk-epetron-n-1c-c320696c.eu-west-1.amazon.com
 (172.19.87.150) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58; Tue, 29 Dec 2026
 11:20:40 +0000
From: Evangelos Petrongonas <epetron@amazon.de>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
CC: Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>, Suzuki K Poulose
	<suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, Will Deacon
	<will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, Catalin Marinas
	<catalin.marinas@arm.com>, Peter Zijlstra <peterz@infradead.org>, Kan Liang
	<kan.liang@linux.intel.com>, Paolo Bonzini <pbonzini@redhat.com>, "Sean
 Christopherson" <seanjc@google.com>, Shuah Khan <shuah@kernel.org>,
	<kvmarm@lists.linux.dev>, <linux-arm-kernel@lists.infradead.org>,
	<kvm@vger.kernel.org>, <linux-perf-users@vger.kernel.org>,
	<linux-kselftest@vger.kernel.org>, <nh-open-source@amazon.com>, "Evangelos
 Petrongonas" <epetron@amazon.de>
Subject: [PATCH 2/6] perf: arm_pmu: Do not reprogram a running counter
Date: Tue, 29 Dec 2026 11:18:37 +0000
Message-ID: <20261229111841.1900768-3-epetron@amazon.de>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261229111841.1900768-1-epetron@amazon.de>
References: <20261229111841.1900768-1-epetron@amazon.de>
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
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA004.ant.amazon.com (10.13.139.19) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

perf stops an event when it throttles it, and starts it again at the
next tick. An overflow handler may have started the event in between.
KVM's kvm_pmu_perf_overflow() does, because a guest counter has to keep
counting. armpmu_start() then programs the period again and drops what
the counter has counted since the handler started it.

Leave an event that is not stopped alone.

Fixes: 15073765285b ("perf/arm: Remove driver-specific throttle support")
Signed-off-by: Evangelos Petrongonas <epetron@amazon.de>
---
A kvm-unit-tests guest counts cycles on an event counter, which it
restarts after each overflow, and on the cycle counter, which it leaves
alone. The same writes start and stop both, so the two have to agree.
Cycles missing on the event counter, out of 1.6 and 1.1 billion, on a
192-core Neoverse V2 machine (VHE mode, HZ=1000) with
kernel.perf_event_max_sample_rate=1000, which is one sample per tick:

                            before the series   with the series
  restart after a delay              14065315                 0
  restart at once                      191507                 0

Over 250 more runs with the series the two counters differ by at most 2
cycles, in either direction, and they do the same without the series at
the default limit.

Before patch 4 this takes a limit of one sample per tick, because each
restart gives the counter a new perf event. Patch 4 keeps the event, and
a guest then gets there by taking more overflows of a counter in a tick
than the limit allows. At the default limit neither loses counts.

An LLM coding assistant was used for the investigation and to draft this
patch, its tests and its changelog under my guidance. I have signed off
the output.

 drivers/perf/arm_pmu.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/perf/arm_pmu.c b/drivers/perf/arm_pmu.c
index 115069565389..6d316daa09d4 100644
--- a/drivers/perf/arm_pmu.c
+++ b/drivers/perf/arm_pmu.c
@@ -301,6 +301,10 @@ static void armpmu_start(struct perf_event *event, int flags)
 	if (flags & PERF_EF_RELOAD)
 		WARN_ON_ONCE(!(hwc->state & PERF_HES_UPTODATE));
 
+	/* An overflow handler may have started a throttled event already */
+	if (!(hwc->state & PERF_HES_STOPPED))
+		return;
+
 	hwc->state = 0;
 	/*
 	 * Set the period again. Some counters can't be stopped, so when we
-- 
2.53.0

