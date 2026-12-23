Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.217
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996685;
	b=3U7yEGCx5i/7J27rpUcUwppbwvoeMFf4S/9fS2FGKUZybXUNnAIdsR2Fsb+E9dCD0fE+
	 84Nj5xz8nVDqLp3bgED3DlAB6GggWXitP2+j3Ov4iNMWLuqqsScr1MzOWBf7C3U8cH2lA
	 kCEzblUZ00imM0L6bFp+VFbXHyvMTCJN2RZdBlPeCi5xIMczztzLxtba5feu7UNFi3DCG
	 A31cvaYHZ/BrkOq2ivEzKWnLXIeBlZbqe07LPZHQRIeoTeIzk7cwJ3ZvFozfWDDghh35q
	 NkTEwas27TP6/vvRQ1EIZRjerbjjCTEbxTJ1pPlG9kkjzjO+XJfbWELp8B8Ta3mokJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996685;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=ChynPDyx7bGEZQq1wH0Z42uJ9sQKCGNo7f5/JXmz6hY=;
	b=OjgFu6cT4zEoXzdAq+23M4k7hVd4JSI3GLgpSZuZcNpHT4JPcvgwEhmHeZZweMIwFuGW
	 B9QYKhkGBtYBHb9fHp9PZIp3L37auAsoyjyaXN8lAeK8EOrTihGMFszTKab56tzVrJtTt
	 yfGaCP85zL+gtQUzixfmeIOhdy+JaSWWG1YRCKgvAm+eGQB/6JnDrsl1JTqAobryS2hbC
	 zWY1hxBPnYnqEEC/m5frL3U0CxXmAyEi63kuY8edbo9DEUWqEBx+ObbstWZ7yiT6YmwNf
	 BewfasX1TOYAStVR9+CQsKzdW55LFXwEl2F7/qG4gyi56HC3Cb6JW5YJMSZQwy9706w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=t4t1NYkz;
	arc=none smtp.remote-ip=113.46.200.217
Received: from canpmsgout02.his.huawei.com (canpmsgout02.his.huawei.com [113.46.200.217])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AFEC606A333
	for <kvmarm@lists.linux.dev>; Wed, 23 Dec 2026 03:31:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AFEC606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=t4t1NYkz
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=ChynPDyx7bGEZQq1wH0Z42uJ9sQKCGNo7f5/JXmz6hY=;
	b=t4t1NYkzOE2ZqDtXyq6lSveDZk/GNvUiW2hOOY/kcA3ArYfW8P1oK7JKdT16vj5WiT80PL7dm
	ND8hZf9bXlZ2wo8H6DjIDiqcJ1yk3w5FLQF7aC2BMLqzOI+OT37MHJSC6aIY1n7PiAWqxWq0H3+
	B8Rk1jspdublW/hGzRqp/4w=
Received: from mail.maildlp.com (unknown [172.19.162.144])
	by canpmsgout02.his.huawei.com (SkyGuard) with ESMTPS id 4jvHY228Kdzcb0q;
	Wed, 23 Dec 2026 11:29:26 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 07E2440538;
	Wed, 23 Dec 2026 11:31:23 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:31:20 +0800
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
Subject: [RFC PATCH 36/86] KVM: arm64: pvm: Deliver VGIC interrupts without hardware LRs
Date: Wed, 23 Dec 2026 11:28:44 +0800
Message-ID: <20261223032939.2588-37-jiangkunkun@huawei.com>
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

From: Qinxiong Yang <yangqinxiong@huawei.com>

Taking an IRQ exception leaves the interrupt pending until the guest
reads IAR1. Before guest entry, use the IAR1 selection rules to find a
deliverable IRQ without acknowledging it.

A pending exception can change the IRQ mask. Call
__kvm_adjust_pc() before testing PSTATE.I (Arm ARM, R_SNLJH) and
queue an EL1 IRQ if unmasked.

Skip the scan while the Distributor has Group 1 disabled. On
re-enable, the Distributor checks the target's active and pending (AP)
list and kicks the vCPU if the CPU interface can signal the interrupt.

On exit there are no hardware list registers to fold back into the
VGIC. Prune the AP list to pick up asynchronous changes. An active SPI
stays on the acknowledging vCPU until ICC_EOIR1_EL1 deactivates it in
EOImode 0. If the SPI is pending again and has been retargeted, the new
target can then acknowledge it without another exit on the old vCPU.

Signed-off-by: Qinxiong Yang <yangqinxiong@huawei.com>
Co-developed-by: Kunkun Jiang <jiangkunkun@huawei.com>
Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/include/asm/kvm_pvm.h |  3 +++
 arch/arm64/kvm/pvm/vgic.c        | 46 ++++++++++++++++++++++++++++++++
 arch/arm64/kvm/vgic/vgic.c       | 14 ++++++++++
 3 files changed, 63 insertions(+)

diff --git a/arch/arm64/include/asm/kvm_pvm.h b/arch/arm64/include/asm/kvm_pvm.h
index e3851540740f..1128affa48c8 100644
--- a/arch/arm64/include/asm/kvm_pvm.h
+++ b/arch/arm64/include/asm/kvm_pvm.h
@@ -13,4 +13,7 @@ struct kvm_vcpu;
 bool kvm_pvm_vgic_cpuif_access(struct kvm_vcpu *vcpu, u32 sysreg,
 			       bool is_write, u64 *val);
 
+bool kvm_pvm_vgic_vcpu_pending_irq(struct kvm_vcpu *vcpu);
+void kvm_pvm_vgic_flush_hwstate(struct kvm_vcpu *vcpu);
+
 #endif /* __ARM64_KVM_PVM_H__ */
diff --git a/arch/arm64/kvm/pvm/vgic.c b/arch/arm64/kvm/pvm/vgic.c
index 7a2e8930c993..dd04fd4286fc 100644
--- a/arch/arm64/kvm/pvm/vgic.c
+++ b/arch/arm64/kvm/pvm/vgic.c
@@ -151,6 +151,25 @@ static u32 pvm_vgic_peek_hppir1(struct kvm_vcpu *vcpu)
 	return best ? best_intid : ICC_IAR1_EL1_SPURIOUS;
 }
 
+static u32 pvm_vgic_peek_iar1(struct kvm_vcpu *vcpu)
+{
+	struct vgic_cpu *vgic_cpu = &vcpu->arch.vgic_cpu;
+	struct vgic_irq *irq;
+	struct vgic_vmcr vmcr;
+	unsigned long flags;
+	u32 intid = ICC_IAR1_EL1_SPURIOUS;
+
+	vgic_v3_get_vmcr(vcpu, &vmcr);
+	raw_spin_lock_irqsave(&vgic_cpu->ap_list_lock, flags);
+	irq = pvm_vgic_pick_irq(vcpu, &vmcr,
+				pvm_vgic_running_priority(vcpu));
+	if (irq)
+		intid = irq->intid;
+	raw_spin_unlock_irqrestore(&vgic_cpu->ap_list_lock, flags);
+
+	return intid;
+}
+
 static u32 pvm_vgic_read_iar1(struct kvm_vcpu *vcpu)
 {
 	struct vgic_cpu *vgic_cpu = &vcpu->arch.vgic_cpu;
@@ -252,6 +271,33 @@ static void pvm_vgic_write_eoir1(struct kvm_vcpu *vcpu, u32 intid)
 		kvm_notify_acked_irq(vcpu->kvm, 0, intid - VGIC_NR_PRIVATE_IRQS);
 }
 
+bool kvm_pvm_vgic_vcpu_pending_irq(struct kvm_vcpu *vcpu)
+{
+	/* Pending IRQs can stay queued while forwarding is disabled. */
+	if (!READ_ONCE(vcpu->kvm->arch.vgic.enabled))
+		return false;
+
+	return pvm_vgic_peek_iar1(vcpu) != ICC_IAR1_EL1_SPURIOUS;
+}
+
+static void pvm_vgic_inject_irq(struct kvm_vcpu *vcpu)
+{
+	__kvm_adjust_pc(vcpu);
+	if (*vcpu_cpsr(vcpu) & PSR_I_BIT)
+		return;
+
+	kvm_pend_exception(vcpu, EXCEPT_AA64_EL1_IRQ);
+}
+
+void kvm_pvm_vgic_flush_hwstate(struct kvm_vcpu *vcpu)
+{
+	if (!irqchip_in_kernel(vcpu->kvm) || !vgic_initialized(vcpu->kvm))
+		return;
+
+	if (kvm_pvm_vgic_vcpu_pending_irq(vcpu))
+		pvm_vgic_inject_irq(vcpu);
+}
+
 bool kvm_pvm_vgic_cpuif_access(struct kvm_vcpu *vcpu, u32 sysreg,
 			       bool is_write, u64 *val)
 {
diff --git a/arch/arm64/kvm/vgic/vgic.c b/arch/arm64/kvm/vgic/vgic.c
index e627ff51f54f..16d91580b877 100644
--- a/arch/arm64/kvm/vgic/vgic.c
+++ b/arch/arm64/kvm/vgic/vgic.c
@@ -11,6 +11,7 @@
 #include <linux/nospec.h>
 
 #include <asm/kvm_hyp.h>
+#include <asm/kvm_pvm.h>
 #include <asm/virt.h>
 
 #include "vgic.h"
@@ -1093,6 +1094,11 @@ static inline void vgic_save_state(struct kvm_vcpu *vcpu)
 /* Sync back the hardware VGIC state into our emulation after a guest's run. */
 void kvm_vgic_sync_hwstate(struct kvm_vcpu *vcpu)
 {
+	if (is_pvm_mode()) {
+		vgic_prune_ap_list(vcpu);
+		return;
+	}
+
 	if (vgic_is_v3(vcpu->kvm)) {
 		/* If nesting, emulate the HW effect from L0 to L1 */
 		if (vgic_state_is_nested(vcpu)) {
@@ -1157,6 +1163,11 @@ static void vgic_flush_state(struct kvm_vcpu *vcpu)
 /* Flush our emulation state into the GIC hardware before entering the guest. */
 void kvm_vgic_flush_hwstate(struct kvm_vcpu *vcpu)
 {
+	if (is_pvm_mode()) {
+		kvm_pvm_vgic_flush_hwstate(vcpu);
+		return;
+	}
+
 	/*
 	 * If in a nested state, we must return early. Two possibilities:
 	 *
@@ -1263,6 +1274,9 @@ int kvm_vgic_vcpu_pending_irq(struct kvm_vcpu *vcpu)
 	unsigned long flags;
 	struct vgic_vmcr vmcr;
 
+	if (is_pvm_mode())
+		return kvm_pvm_vgic_vcpu_pending_irq(vcpu);
+
 	if (vgic_is_v5(vcpu->kvm)) {
 		if (READ_ONCE(vcpu->arch.vgic_cpu.vgic_v5.gicv5_vpe.db_fired))
 			return true;
