Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.218.115.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798543300;
	b=JM06r96Qv8+xYDXKjpbp7hLSTQ6nCnVKec428MrlruX1C1o72tveUHEG2kxd59w9u40e
	 Pvpr+M8efnIcCRy47R8YjWwlJrLttI+ED/GWTaJZJF8XhEBuEKrQYrlbJRHDqdBr8Fqwt
	 wm5eQnraTvpn5d2ITm4JYAiglo88JRk9toi1HGxY2QfFGq+PFmNlmRqpzMftqLrloJ8qC
	 JiZ39704kpydiwYarnDeUI8dy9vF2Tb3ZkymphgLSp8O7hDn8LvhB2Eti+ALRc4w44Ct+
	 v9orejymbLKrpBzycnJn9CvgbS5vZYrJg9+2MhO6KnQQC44Bkx0neDM3ZusFjOXTTiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798543300;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=Q5SclSHy5xEs/VPwXnmYA8QqBXaIfj++FpdRNasUcMI=;
	b=oHPwdleCUJI9L5dByZ4h/zx4mK4+VqngIo0Z6H3Spgnb5X8h+WsBhffDhmYoeR1tdliQ
	 tE4i1LuoCkhNcbrko9pm4Ksq5V7dNVmo5R9+g1Mvqg9MWCei/rqrQh2nkECi2OdR+VJ8x
	 OFNhkrsGPmYISxPMLByjhFPa6XyF5fgQe2GnqjXR0x8u/CJwqQDISB4gG+AyLt4VY2j72
	 N1CerSczYKAS5zEgdyzqIuGMOpvb6CS10mzwlFqNTOWUuqRSJRK6z2PjXS3ru7SvxmYGp
	 sUMSriW7F0pInRdV168lWNPs/JrWHsP5JEbuFO8fF+GR/IYEK000RNEaCm0vVinTvLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.de;
	spf=pass smtp.mailfrom=amazon.de;
	dkim=pass header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=WtIUZzue;
	arc=none smtp.remote-ip=34.218.115.239
Received: from pdx-out-013.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-013.esa.us-west-2.outbound.mail-perimeter.amazon.com [34.218.115.239])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD7FB606A31F
	for <kvmarm@lists.linux.dev>; Tue, 29 Dec 2026 11:21:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD7FB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=WtIUZzue
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1798543299; x=1830079299;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=Q5SclSHy5xEs/VPwXnmYA8QqBXaIfj++FpdRNasUcMI=;
  b=WtIUZzuegu37XayZCjO+wHsrAcbb1TdAK5XK57V/IZfJV0LVF7Kh+O3o
   QzKevSt1ieEfnWCFhmcIo81ZegRS+g08r1EFvn1rT6V9vohhN42SDvbml
   flRamg14SmzHyY+56nQ6IcMwLuiEk4Sn+LHDg1LIPE7anRmxjh5heZpof
   OUgEHVTG9GSlilHK4s9hDlJtVym5Z5m+HpqmjxZdFdTmo2R3PbiXIduy1
   TcwUt8RmVm6ScqjFVsNuKKdUZ4N0BoKulIltcTGcLRg7taqsWA3tq2ABs
   pvOuGH/p/4L2vV/l3iRrpq/sdB7ypK9x1/3FqeJ3rv1p+5xQkIY61LHdX
   w==;
X-CSE-ConnectionGUID: Pj7ejOlRQvG1Ac2HignjYA==
X-CSE-MsgGUID: LCcDvlCaR5q7FuiRP3SD0Q==
X-IronPort-AV: E=Sophos;i="6.29,133,1794873600"; 
   d="scan'208";a="38181976"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-013.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 11:21:37 +0000
Received: from EX19MTAUWB002.ant.amazon.com [205.251.233.111:23124]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.45.7:2525] with esmtp (Farcaster)
 id 04b88c29-d004-42af-b14d-6cf8139790fd; Tue, 29 Dec 2026 11:21:37 +0000 (UTC)
X-Farcaster-Flow-ID: 04b88c29-d004-42af-b14d-6cf8139790fd
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB002.ant.amazon.com (10.250.64.231) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Tue, 29 Dec 2026 11:21:36 +0000
Received: from dev-dsk-epetron-n-1c-c320696c.eu-west-1.amazon.com
 (172.19.87.150) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58; Tue, 29 Dec 2026
 11:21:33 +0000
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
Subject: [PATCH 3/6] KVM: arm64: PMU: Factor out perf event attribute setup
Date: Tue, 29 Dec 2026 11:18:38 +0000
Message-ID: <20261229111841.1900768-4-epetron@amazon.de>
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
X-ClientProxiedBy: EX19D031UWA003.ant.amazon.com (10.13.139.47) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

Move the code that works out the attributes of a counter's perf event
into kvm_pmu_perf_event_attr(), so that they can be compared with the
attributes of an existing event. The period and the enable state stay
in kvm_pmu_create_perf_event(), as they change while the event exists.

No functional change intended.

Signed-off-by: Evangelos Petrongonas <epetron@amazon.de>
---
An LLM coding assistant was used for the investigation and to draft this
patch, its tests and its changelog under my guidance. I have signed off
the output.

 arch/arm64/kvm/pmu-emul.c | 67 +++++++++++++++++++++++----------------
 1 file changed, 40 insertions(+), 27 deletions(-)

diff --git a/arch/arm64/kvm/pmu-emul.c b/arch/arm64/kvm/pmu-emul.c
index 0a8642c23635..790754d479f5 100644
--- a/arch/arm64/kvm/pmu-emul.c
+++ b/arch/arm64/kvm/pmu-emul.c
@@ -707,22 +707,20 @@ static int kvm_map_pmu_event(struct kvm *kvm, unsigned int eventsel)
 	return eventsel;
 }
 
-/**
- * kvm_pmu_create_perf_event - create a perf event for a counter
- * @pmc: Counter context
+/*
+ * Fill in the attributes of the perf event that backs a counter, except for
+ * its period and enable state. Returns false if no perf event backs it.
  */
-static void kvm_pmu_create_perf_event(struct kvm_pmc *pmc)
+static bool kvm_pmu_perf_event_attr(struct kvm_pmc *pmc,
+				    struct perf_event_attr *attr)
 {
 	struct kvm_vcpu *vcpu = kvm_pmc_to_vcpu(pmc);
 	struct arm_pmu *arm_pmu = vcpu->kvm->arch.arm_pmu;
-	struct perf_event *event;
-	struct perf_event_attr attr;
 	int eventsel;
 	u64 evtreg;
 
 	evtreg = kvm_pmc_read_evtreg(pmc);
 
-	kvm_pmu_stop_counter(pmc);
 	if (pmc->idx == ARMV8_PMU_CYCLE_IDX)
 		eventsel = ARMV8_PMUV3_PERFCTR_CPU_CYCLES;
 	else
@@ -734,7 +732,7 @@ static void kvm_pmu_create_perf_event(struct kvm_pmc *pmc)
 	 */
 	if (eventsel == ARMV8_PMUV3_PERFCTR_SW_INCR ||
 	    eventsel == ARMV8_PMUV3_PERFCTR_CHAIN)
-		return;
+		return false;
 
 	/*
 	 * If we have a filter in place and that the event isn't allowed, do
@@ -742,7 +740,7 @@ static void kvm_pmu_create_perf_event(struct kvm_pmc *pmc)
 	 */
 	if (vcpu->kvm->arch.pmu_filter &&
 	    !test_bit(eventsel, vcpu->kvm->arch.pmu_filter))
-		return;
+		return false;
 
 	/*
 	 * Don't create an event if we're running on hardware that requires
@@ -750,35 +748,50 @@ static void kvm_pmu_create_perf_event(struct kvm_pmc *pmc)
 	 */
 	eventsel = kvm_map_pmu_event(vcpu->kvm, eventsel);
 	if (eventsel < 0)
-		return;
+		return false;
 
-	memset(&attr, 0, sizeof(struct perf_event_attr));
-	attr.type = arm_pmu->pmu.type;
-	attr.size = sizeof(attr);
-	attr.pinned = 1;
-	attr.disabled = !kvm_pmu_counter_is_enabled(pmc);
-	attr.exclude_user = !kvm_pmc_counts_at_el0(pmc);
-	attr.exclude_hv = 1; /* Don't count EL2 events */
-	attr.exclude_host = 1; /* Don't count host events */
-	attr.config = eventsel;
+	memset(attr, 0, sizeof(*attr));
+	attr->type = arm_pmu->pmu.type;
+	attr->size = sizeof(*attr);
+	attr->pinned = 1;
+	attr->exclude_user = !kvm_pmc_counts_at_el0(pmc);
+	attr->exclude_hv = 1; /* Don't count EL2 events */
+	attr->exclude_host = 1; /* Don't count host events */
+	attr->config = eventsel;
 
 	/*
 	 * Filter events at EL1 (i.e. vEL2) when in a hyp context based on the
 	 * guest's EL2 filter.
 	 */
 	if (unlikely(is_hyp_ctxt(vcpu)))
-		attr.exclude_kernel = !kvm_pmc_counts_at_el2(pmc);
+		attr->exclude_kernel = !kvm_pmc_counts_at_el2(pmc);
 	else
-		attr.exclude_kernel = !kvm_pmc_counts_at_el1(pmc);
+		attr->exclude_kernel = !kvm_pmc_counts_at_el1(pmc);
 
-	/*
-	 * If counting with a 64bit counter, advertise it to the perf
-	 * code, carefully dealing with the initial sample period
-	 * which also depends on the overflow.
-	 */
+	/* If counting with a 64bit counter, advertise it to the perf code */
 	if (kvm_pmc_is_64bit(pmc))
-		attr.config1 |= PERF_ATTR_CFG1_COUNTER_64BIT;
+		attr->config1 |= PERF_ATTR_CFG1_COUNTER_64BIT;
+
+	return true;
+}
+
+/**
+ * kvm_pmu_create_perf_event - create a perf event for a counter
+ * @pmc: Counter context
+ */
+static void kvm_pmu_create_perf_event(struct kvm_pmc *pmc)
+{
+	struct perf_event *event;
+	struct perf_event_attr attr;
+
+	kvm_pmu_stop_counter(pmc);
+
+	if (!kvm_pmu_perf_event_attr(pmc, &attr))
+		return;
+
+	attr.disabled = !kvm_pmu_counter_is_enabled(pmc);
 
+	/* The sample period depends on where the counter overflows */
 	attr.sample_period = compute_period(pmc, kvm_pmu_get_pmc_value(pmc));
 
 	event = perf_event_create_kernel_counter(&attr, -1, current,
-- 
2.53.0

