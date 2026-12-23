Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996707;
	b=K7j7Rov1Mzobq9zQIyyhXm5rmy6gs3uy+uUBMebbTKhpjV4PC3gsXzZV8nhqJ6tyCEap
	 3g6eYksZAcd/NYu/bY4DaiOuJy62FveuEcUdCdfU6e/d9JmErVaUMKrXQHxic4u1pLpo2
	 EAX40VHeUaJ7ER1woxqYMFbeNAbPVQlcKnLDMbdj7pjBTS0awgAHI0qYvcQjtcBrtpdoJ
	 ipacZ/fltLu18YKAexU4ctoxCnbm2O105tkzBO31YlUNpNXCI1XQtBNtDscYR1zDyiCIM
	 cePI6sV8Ewv0agtJZF5J8HbV/005bkjdIUnfTf1hOEO5aclTmxq8rA0ro0Rn+3zLmCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996707;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=Prt1/lqKJE65k4JPEcUYtr4Esh3f+T0tT6W4arVZNzI=;
	b=EZykp3n7J3qFpntwBfq8YVGyc3JdKxp59Fmll16iWwkVDHsUpbWSrqF+DUgvx1svLX/2
	 c61bostCmu+Km2A0fPUKfjuz62qgX5qASiC/vDDwT8ZvUNZasDh+965u58uok0YieE/EW
	 gcQnpTmnEFs7ZEAIqoG+HOt43VwhV/VTPjVn8gAB/L/EXzI3fMBjnyV7c6kvvwhCZFeP+
	 Wy5U7uCVNvvprUfLtCTxDOpYXA2Kq3Pr7dNFcCDXYmRlCasiwJd41wLeRUKi2VNGK16xu
	 8oTeIuvvM15rydC7N6SRXlIDALmyPBL/w6bP2JyP2GiHei1OWv3wVJ3y1pXMVU4n8Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=VSSU6OiR;
	arc=none smtp.remote-ip=113.46.200.220
Received: from canpmsgout05.his.huawei.com (canpmsgout05.his.huawei.com [113.46.200.220])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87DFA606A681
	for <kvmarm@lists.linux.dev>; Wed, 23 Dec 2026 03:31:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87DFA606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=VSSU6OiR
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=Prt1/lqKJE65k4JPEcUYtr4Esh3f+T0tT6W4arVZNzI=;
	b=VSSU6OiRj9vcb3DCI2Dd8Nb463kpu9jS7Q9QZ06qkOg2bJ7JNKQ6vDNw+XmC5/Ws/eBONGIIH
	VPJng1Ii1zvrGdNU/bhRXXVjvesVYFNnzFVbH9NjtWmjMW8FKShE72hu/zyszT3aHczle3HgZEf
	x2mvS45cTIHHNms1ZY5vac4=
Received: from mail.maildlp.com (unknown [172.19.162.144])
	by canpmsgout05.his.huawei.com (SkyGuard) with ESMTPS id 4jvHYt75LTz12LDM;
	Wed, 23 Dec 2026 11:30:10 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 950BA4056E;
	Wed, 23 Dec 2026 11:31:44 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:31:42 +0800
From: Kunkun Jiang <jiangkunkun@huawei.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, Fuad
 Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, Steffen Eiden
	<seiden@linux.ibm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu
	<yuzenghui@huawei.com>, Paolo Bonzini <pbonzini@redhat.com>, Sean
 Christopherson <seanjc@google.com>, Will Deacon <will@kernel.org>
CC: <kvmarm@lists.linux.dev>, <linux-arm-kernel@lists.infradead.org>,
	<kvm@vger.kernel.org>, <xiexiaodong16@huawei.com>, <chenlijun42@huawei.com>,
	<liangjiechao@huawei.com>, <huyuyi1@huawei.com>, <lutong14@huawei.com>,
	<yangqinxiong@huawei.com>, <wanghaibin.wang@huawei.com>,
	<wangyanan55@huawei.com>, Kunkun Jiang <jiangkunkun@huawei.com>
Subject: [RFC PATCH 46/86] KVM: arm64: pvm: Use EL1 TLB maintenance for shadow tables
Date: Wed, 23 Dec 2026 11:28:54 +0800
Message-ID: <20261223032939.2588-47-jiangkunkun@huawei.com>
X-Mailer: git-send-email 2.50.1.windows.1
In-Reply-To: <20261223032939.2588-1-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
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
X-ClientProxiedBy: kwepems100001.china.huawei.com (7.221.188.238) To
 whupemk300006.china.huawei.com (7.152.184.9)

The VHE callbacks switch EL2 state to invalidate stage-2 translations.
Handle PVM before that switch, as the host runs at EL1.

One IPA can be mapped at several VAs. Even for an IPA or range
request, invalidate all EL1 stage-1 translations for the current VMID.
Use TLBI VMALLE1 for local IPA requests and TLBI VMALLE1IS to
broadcast across the Inner Shareable domain (DDI0487M.c C5.5.77 and
C5.5.78, Arm ARM, R_QRNJC).

Complete broadcasts with __tlbi_sync_s1ish_kernel() so affected CPUs
get the arm64 TLBI erratum workaround.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/kvm/hyp/vhe/tlb.c | 37 ++++++++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)

diff --git a/arch/arm64/kvm/hyp/vhe/tlb.c b/arch/arm64/kvm/hyp/vhe/tlb.c
index 33ac9a8c954e..d6ecc65fb54a 100644
--- a/arch/arm64/kvm/hyp/vhe/tlb.c
+++ b/arch/arm64/kvm/hyp/vhe/tlb.c
@@ -9,6 +9,7 @@
 #include <asm/kvm_hyp.h>
 #include <asm/kvm_mmu.h>
 #include <asm/tlbflush.h>
+#include <asm/virt.h>
 
 struct tlb_inv_context {
 	struct kvm_s2_mmu	*mmu;
@@ -89,11 +90,24 @@ static void exit_vmid_context(struct tlb_inv_context *cxt)
 	local_irq_restore(cxt->flags);
 }
 
+static void pvm_tlb_flush_all(void)
+{
+	dsb(ishst);
+	__tlbi(vmalle1is);
+	__tlbi_sync_s1ish_kernel();
+	isb();
+}
+
 void __kvm_tlb_flush_vmid_ipa(struct kvm_s2_mmu *mmu,
 			      phys_addr_t ipa, int level)
 {
 	struct tlb_inv_context cxt;
 
+	if (is_pvm_mode()) {
+		pvm_tlb_flush_all();
+		return;
+	}
+
 	dsb(ishst);
 
 	/* Switch to requested VMID */
@@ -125,6 +139,14 @@ void __kvm_tlb_flush_vmid_ipa_nsh(struct kvm_s2_mmu *mmu,
 {
 	struct tlb_inv_context cxt;
 
+	if (is_pvm_mode()) {
+		dsb(nshst);
+		__tlbi(vmalle1);
+		dsb(nsh);
+		isb();
+		return;
+	}
+
 	dsb(nshst);
 
 	/* Switch to requested VMID */
@@ -157,6 +179,11 @@ void __kvm_tlb_flush_vmid_range(struct kvm_s2_mmu *mmu,
 	struct tlb_inv_context cxt;
 	unsigned long stride;
 
+	if (is_pvm_mode()) {
+		pvm_tlb_flush_all();
+		return;
+	}
+
 	/*
 	 * Since the range of addresses may not be mapped at
 	 * the same level, assume the worst case as PAGE_SIZE
@@ -184,6 +211,11 @@ void __kvm_tlb_flush_vmid(struct kvm_s2_mmu *mmu)
 {
 	struct tlb_inv_context cxt;
 
+	if (is_pvm_mode()) {
+		pvm_tlb_flush_all();
+		return;
+	}
+
 	dsb(ishst);
 
 	/* Switch to requested VMID */
@@ -213,6 +245,11 @@ void __kvm_flush_cpu_context(struct kvm_s2_mmu *mmu)
 
 void __kvm_flush_vm_context(void)
 {
+	if (is_pvm_mode()) {
+		pvm_tlb_flush_all();
+		return;
+	}
+
 	dsb(ishst);
 	__tlbi(alle1is);
 	__tlbi_sync_s1ish_hyp();
