Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.42.203.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798543211;
	b=mT914Mt3W+b++AVk9DdaSZUoreoE1VAqKAy+HPE1ymGK/218Wys7uU/4oTpJwSNwD71j
	 mtSAOQYCQh2kRC1wFnZVthxisouS+9CbahZOAUZdHALLAA4WP/+9xrBepWIIE/1/LN7/E
	 JW+dS2tIgFGbPWB7ILv7GaEfm3q1RXWAaCxsBB0e9U30MlreRjihaCJqcUDaOeFSioFNG
	 hru9ARubMexm6UMMmpWgvLA7fybGTVCO1Hq8Aem/ReDPDiMOvlVUop0Fk61hd9r8rC/dh
	 c1HpyS0/kOuwyq/RdVSJ0Lg9ybeyg/UAWzvC23zrDthUeVn8e2mVzNolRWpzY4PAKDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798543211;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=PG23OzH3OCE13i8TlTYAUxvNkUq2TaewdR2UNgNhI/A=;
	b=FrgnZRyzMQ29zWJGtVGIgE5iZ40B/q7dDh2iFAadpXY3IghGONwFhX8UmUzHdTsyQj+7
	 kXBQYceOkn0T7I7Q7jpsfFeKd0T5oGKQ8vHxOv1zTzV4zu1LXXtVcO6C/jxOtB2wkbbuW
	 3/MZWSArcn9ofKj7YojCXShVhYLKFuf7tACkZzc/YiUKZRnPkecspNNuaZecj4SvlKPCi
	 l+splKYJwRLycZ3ufKrsbL5lATQbk9KjpMRxUshq8w0FHYpKyFpNT1E5Dhean/kh9GF/L
	 wTzbNRVzvCnbfBvHWmR8JzQO3gcEpEiErLfFtvFHIxL/0gAE9RT4kX/+peLHaaOrhlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.de;
	spf=pass smtp.mailfrom=amazon.de;
	dkim=pass header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=qDFRtfbm;
	arc=none smtp.remote-ip=52.42.203.116
Received: from pdx-out-008.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-008.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.42.203.116])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAAF4606A31F
	for <kvmarm@lists.linux.dev>; Tue, 29 Dec 2026 11:20:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAAF4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=qDFRtfbm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1798543210; x=1830079210;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=PG23OzH3OCE13i8TlTYAUxvNkUq2TaewdR2UNgNhI/A=;
  b=qDFRtfbmCCp8s///k+xyupntBMboPXIEEBZnvJ/IeL3407hOfAbDuJHu
   +b0E4PX4WwnZfevRgMdvXIWZJkcNCE56Y4+yx/V9da/OyZni7XS9XYAMb
   42CJAbsowvH5FdrlWIZK50/LMv+rDhg29ivt/QYVn9J2RUSLGg5QqTKY1
   APgxFC1LGI9IOzKXQZmTmEeFS2NpIQ7lC5ak/FXQtfRQI0KlfU1csR9P4
   zIfU0AlHBERka4oeszI/gMegrlBHr/5lH/tXiWP40kU2cBtcoP9NkLiu9
   A/gX3Ez+6I9uluzBXMZyRDJ8z9L687TspWRYZgm9NJHu5nA9R0/aHsAEv
   g==;
X-CSE-ConnectionGUID: oU9BtSPlTWK7TSB/f8U1uQ==
X-CSE-MsgGUID: +vW8LSv1Qdu77H/W6rBI4A==
X-IronPort-AV: E=Sophos;i="6.29,133,1794873600"; 
   d="scan'208";a="38381334"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-008.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 11:20:07 +0000
Received: from EX19MTAUWA002.ant.amazon.com [205.251.233.234:29862]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.25.218:2525] with esmtp (Farcaster)
 id 1879f63d-42c0-4411-9bbb-056330cf5ba1; Tue, 29 Dec 2026 11:20:07 +0000 (UTC)
X-Farcaster-Flow-ID: 1879f63d-42c0-4411-9bbb-056330cf5ba1
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA002.ant.amazon.com (10.250.64.202) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Tue, 29 Dec 2026 11:20:06 +0000
Received: from dev-dsk-epetron-n-1c-c320696c.eu-west-1.amazon.com
 (172.19.87.150) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58; Tue, 29 Dec 2026
 11:20:03 +0000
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
Subject: [PATCH 1/6] KVM: arm64: PMU: Invalidate perf events when the vCPU thread changes
Date: Tue, 29 Dec 2026 11:18:36 +0000
Message-ID: <20261229111841.1900768-2-epetron@amazon.de>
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
X-ClientProxiedBy: EX19D031UWC003.ant.amazon.com (10.13.139.252) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

A guest counter is backed by a perf event, which counts for the thread
that created it. When userspace runs the vCPU from another thread, the
events still count for the old one. The guest's counters no longer
follow the vCPU until the guest writes to them, which creates the
events again.

Invalidate the events when the vCPU thread changes, so that they are
created for the thread that runs the vCPU now.

Fixes: 7f7663587165 ("arm64: KVM: PMU: Add perf event map and introduce perf event creating function")
Signed-off-by: Evangelos Petrongonas <epetron@amazon.de>
---
The selftest of patch 5 fails without this patch: the guest's cycle
counter does not advance once a second thread runs the vCPU. It passes
with this patch alone under QEMU (TCG with EL2), and with the series on
a 192-core Neoverse V2 machine, in VHE, nVHE and protected mode each.

The Fixes tag comes without Cc: stable, as the fix uses
kvm_pmu_invalidate_event_mask() from the vPMU fixes this series is
based on.

An LLM coding assistant was used for the investigation and to draft this
patch, its tests and its changelog under my guidance. I have signed off
the output.

 arch/arm64/kvm/arm.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
index 87ba67110a85..fd00f601e792 100644
--- a/arch/arm64/kvm/arm.c
+++ b/arch/arm64/kvm/arm.c
@@ -1129,6 +1129,10 @@ int kvm_vcpu_first_run_init(struct kvm_vcpu *vcpu)
 
 int kvm_arch_vcpu_run_pid_change(struct kvm_vcpu *vcpu)
 {
+	/* The perf events count for the thread that created them */
+	if (vcpu_has_run_once(vcpu))
+		kvm_pmu_invalidate_event_mask(vcpu, kvm_pmu_implemented_counter_mask(vcpu));
+
 	return kvm_vcpu_first_run_init(vcpu);
 }
 
-- 
2.53.0

