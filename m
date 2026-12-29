Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.246.77.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798543396;
	b=qtBNVT0l7r93Vn2bvQMAsTkSUq7iq2s39ddlj2zjpBsM/7RvYOR6bRPPHjcLOLuJsoUI
	 Kd5Va41UazNkeyFiisAFfLQExVmNJRaj1dslmRecGDNPpG3xYiqBmmHcPdtotGkSTvnyE
	 +dm2L+iskWmP+XeTAoTrc2zaXqjcZh0IO1TH0wtsbeAea7tIR6+/zPJ7boFI/eD99N0bl
	 bM6RGXaURteGFoygZN7TtXC2uygHOIknRU5fS3V+KjLKRbYYhdzMOj4QjUWEDaGwsJAqt
	 i4SEqhIHKzcfebSw1Kp2niywV8P99ouS7KATJmW/GpLk/sCxx17nMye9WuI8p36t2jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798543396;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=umJ38f82QkTkz5XUWjXHMGws67EjIbbv9+6AZO6VBmE=;
	b=gvyLlTDPVCI6cb7kG9HTRzq+cMs9mrKYAbnnLGjY5u9OLMTL6lWWK1JtEp4QM398JkV9
	 v0QsKD02p0TnhlLZKm1+3y3sUDI9c6yViZo3I7jT6fk/y/xV83Scn2zEX9yAlYUjlz96M
	 EVxnHoOLZB29nj8iRd4esYr1T9F6KaI4iZ1eVMA9EjZlf7tv5BTpa6jX1j1MPMpMZ3lq4
	 0yaJj3GJWa8siNU16NqUVBNCjoQFg4DYD5CNtgN/UAmYqXyLV20EzeUNrvvkV+W4dFD0S
	 T39Ur1EUeTh0G2r6eKqwUQXCSv+scAbZNL52mbRla5pol+TrVTs3uDcgx+eT2D34UpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.de;
	spf=pass smtp.mailfrom=amazon.de;
	dkim=pass header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=nrqmTkhV;
	arc=none smtp.remote-ip=44.246.77.92
Received: from pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.77.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8756F606A330
	for <kvmarm@lists.linux.dev>; Tue, 29 Dec 2026 11:23:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8756F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=nrqmTkhV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1798543396; x=1830079396;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=umJ38f82QkTkz5XUWjXHMGws67EjIbbv9+6AZO6VBmE=;
  b=nrqmTkhV1Pj4/qK/hd353S+nXdogeenMYBZStzl4pbu3qZk46e2D/mk7
   0WlbQKwo2YAPlGTLCNKRvIngcOPQChSLpIdoLkbG8cZJiIg80DBHtsM0M
   hsx5NthdIF0u5PAGQFWJHmo+gPLsh/mRl4pkcHwmxhL+t/Aw1ayQPa2PA
   RXYjxw7pD8DQ7Ct9uK5pfd9PbSD1+gttaGnkDotdZKIAnTeyS3TDlbRXA
   GdrIrdrVYV6c1QkWZoWtU1DX0iMHLX/yg6admyZ8nL6RQJ3GsOjg1F38A
   z4m69wl952Bdj71lci9n7efNg2LAh4SQb+JOVSCqX/Fn+UANKmrMDvs1M
   w==;
X-CSE-ConnectionGUID: EaXgPStRRli3MRloZIlfMg==
X-CSE-MsgGUID: HX8uSxOlQq2OQ7sy24XeXg==
X-IronPort-AV: E=Sophos;i="6.29,133,1794873600"; 
   d="scan'208";a="38298045"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 11:23:15 +0000
Received: from EX19MTAUWA001.ant.amazon.com [205.251.233.182:12661]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.34.141:2525] with esmtp (Farcaster)
 id c9f2f92f-d4fc-4004-8696-aca1f142b1b4; Tue, 29 Dec 2026 11:23:15 +0000 (UTC)
X-Farcaster-Flow-ID: c9f2f92f-d4fc-4004-8696-aca1f142b1b4
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA001.ant.amazon.com (10.250.64.204) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Tue, 29 Dec 2026 11:23:15 +0000
Received: from dev-dsk-epetron-n-1c-c320696c.eu-west-1.amazon.com
 (172.19.87.150) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58; Tue, 29 Dec 2026
 11:23:11 +0000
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
Subject: [PATCH 6/6] KVM: arm64: selftests: Test PMU counter restarts in vpmu_counter_access
Date: Tue, 29 Dec 2026 11:18:41 +0000
Message-ID: <20261229111841.1900768-7-epetron@amazon.de>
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
X-ClientProxiedBy: EX19D031UWC004.ant.amazon.com (10.13.139.246) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

Linux restarts a counter by writing its value and then its event type.
Do that with the cycle counter in the overflow test, and check that the
written value reads back and that the interrupt arrives once the new
value has overflowed. Check that a write to a running counter moves its
overflow too, that writing the same type leaves a running counter alone,
and that a filter which excludes the guest's exception level stops it.

Signed-off-by: Evangelos Petrongonas <epetron@amazon.de>
---
The restart cases pass with and without the series, under QEMU (TCG with
EL2) and on a 192-core Neoverse V2 machine, in VHE, nVHE and protected
mode.

An LLM coding assistant was used for the investigation and to draft this
patch, its tests and its changelog under my guidance. I have signed off
the output.

 .../selftests/kvm/arm64/vpmu_counter_access.c | 55 +++++++++++++++++++
 1 file changed, 55 insertions(+)

diff --git a/tools/testing/selftests/kvm/arm64/vpmu_counter_access.c b/tools/testing/selftests/kvm/arm64/vpmu_counter_access.c
index e898cf4f5c36..3b46dc45600f 100644
--- a/tools/testing/selftests/kvm/arm64/vpmu_counter_access.c
+++ b/tools/testing/selftests/kvm/arm64/vpmu_counter_access.c
@@ -685,6 +685,59 @@ static void test_cycle_counter_overflow(enum overflow_wait wait)
 	overflow_stop(CYCLE_COUNTER);
 }
 
+/*
+ * Restart the cycle counter the way Linux does, by writing its value and then
+ * its event type, and check that it counts and overflows from the new value.
+ */
+static void test_cycle_counter_restart(enum overflow_wait wait)
+{
+	const u64 start = -CYCLES_TO_OVERFLOW;
+	u64 type = read_sysreg(pmccfiltr_el0);
+	u64 val;
+	int i;
+
+	for (i = 0; i < NR_OVERFLOWS; i++) {
+		overflow_stop(CYCLE_COUNTER);
+		write_sysreg(start, pmccntr_el0);
+		write_sysreg(type, pmccfiltr_el0);
+		isb();
+		GUEST_ASSERT_EQ(read_sysreg(pmccntr_el0), start);
+
+		overflow_start(CYCLE_COUNTER, CYCLE_COUNTER);
+		wait_for_overflow(wait, CYCLE_COUNTER);
+		/* The counter has wrapped by the time of its interrupt. */
+		GUEST_ASSERT(read_sysreg(pmccntr_el0) < start);
+	}
+
+	/* Writing the same type leaves a running counter alone. */
+	val = read_sysreg(pmccntr_el0);
+	write_sysreg(type, pmccfiltr_el0);
+	isb();
+	GUEST_ASSERT(read_sysreg(pmccntr_el0) > val);
+	GUEST_ASSERT(read_sysreg(pmccntr_el0) < start);
+
+	/* A write to a running counter moves its overflow as well. */
+	WRITE_ONCE(irq_count, 0);
+	WRITE_ONCE(irq_ovs, 0);
+	write_sysreg(start, pmccntr_el0);
+	isb();
+	wait_for_overflow(wait, CYCLE_COUNTER);
+	GUEST_ASSERT(read_sysreg(pmccntr_el0) < start);
+
+	/* The counter stops when its filter excludes the guest's exception level. */
+	write_sysreg(ARMV8_PMU_EXCLUDE_EL1, pmccfiltr_el0);
+	isb();
+	val = read_sysreg(pmccntr_el0);
+	for (i = 0; i < 10000; i++)
+		cpu_relax();
+	GUEST_ASSERT_EQ(read_sysreg(pmccntr_el0), val);
+	write_sysreg(type, pmccfiltr_el0);
+	isb();
+	GUEST_ASSERT(read_sysreg(pmccntr_el0) > val);
+
+	overflow_stop(CYCLE_COUNTER);
+}
+
 static void test_overflow_irq_disabled(void)
 {
 	u64 deadline, ovs;
@@ -758,6 +811,8 @@ static void guest_overflow_code(void)
 
 	test_cycle_counter_overflow(WAIT_QUIET);
 	test_cycle_counter_overflow(WAIT_TRAPPING);
+	test_cycle_counter_restart(WAIT_QUIET);
+	test_cycle_counter_restart(WAIT_TRAPPING);
 	test_overflow_irq_disabled();
 
 	if (get_pmcr_n(read_sysreg(pmcr_el0)) >= 2 &&
-- 
2.53.0

