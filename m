Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.219
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996679;
	b=ckBewbuAKtv/iFqmYf5vlP+Ye6FVdwgwVlyhGtgYyaoIj1GTQvsjczbC9rn1xQlTmYYF
	 c/jEQtLOCWfUy3yrp86XQkEfA1CQl8Nd9HPbVx+AYetlAHy2IBQS7ghplSdtBYjUUx5hY
	 7/GkW/WyeHy3Rx2lCGxvlEHsMawqiXHnRpdUTBK9UtNI+Jk1CF7cGiLrnY4Mc0hLejCIZ
	 8QlAwOgkkXJkbsQEeJsgQQe3Eh86bXvoJKeV4tz+EcbSjmUvOBQ7XsrcZz5j3dGHI/2s9
	 0a6p0ZzEj/g9vsDvvxhvVhE6qXYhLhVXwi8rzmDtyhWuYY76a/3dxC8Ih/FLB3ZWOFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996679;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=smQEZvqeMNf9D9HdbZmhLOPkM8WIw2ZQK3oq6A0g8eU=;
	b=3KE1isTwfsfzl9cCz/PjsW011D4OrB1sn2HnQn8m7JI6hQPtaWIi4JVLfpBJUkaMJh1K
	 a4RECc94I25a/K6ISBqOb63sWn4UHi3Uf6xRPYx5KVmX+TUkCzEqiZ/JvVdV/IGh1cwxC
	 EkBUtSSGgKwD2XKQk2LfLw19KLod3rBMmCvcTHKRJmgTYWwC2PevdMOx9czQuFz3rE6Jf
	 3E1OQAVyVzUKOFiB+4w8B5Tb1PHntMz8edinxrfj5sBlM7pzy1ZZUJDRnSJr7iPbQKEUe
	 FVta9VGIhsy7+AVMOwablc4U9uT2xV7cibOb7eQz98FRJYmVBxKEL3eeb7ETAstxdgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=rOIAeFGq;
	arc=none smtp.remote-ip=113.46.200.219
Received: from canpmsgout04.his.huawei.com (canpmsgout04.his.huawei.com [113.46.200.219])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46F7C606A680
	for <kvmarm@lists.linux.dev>; Wed, 23 Dec 2026 03:31:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46F7C606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=rOIAeFGq
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=smQEZvqeMNf9D9HdbZmhLOPkM8WIw2ZQK3oq6A0g8eU=;
	b=rOIAeFGqy138ztnCO7AfHS+b4L9ZNrYKt8VVLVSYjyUAkXO+RpoumvZnGlx20Wk7RUr/rXlKO
	qYMVxqZQHsFYl2PqXXEHH6H8fcoqA+C6WhEGHQrBI4z6bh1jXaFfsy1tWzOkj5i7e8JCkyuWpfl
	eiUovrJSn80Q9Mmw3JXBQeA=
Received: from mail.maildlp.com (unknown [172.19.163.104])
	by canpmsgout04.his.huawei.com (SkyGuard) with ESMTPS id 4jvHYJ1CJgz1prkq;
	Wed, 23 Dec 2026 11:29:40 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 7E1424057F;
	Wed, 23 Dec 2026 11:31:16 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:31:14 +0800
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
Subject: [RFC PATCH 33/86] KVM: arm64: pvm: Initialize a software GICv3 without EL2
Date: Wed, 23 Dec 2026 11:28:41 +0800
Message-ID: <20261223032939.2588-34-jiangkunkun@huawei.com>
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

The VGIC probe gets its list register count from ICH_VTR_EL2. An EL1
host cannot read that register or switch ICH state on vCPU load and put.

Pass a static GICv3 description to the common VGIC probe and device
registration code. Give the software CPU interface 16-bit INTIDs and
five priority bits without probing the hardware. Skip maintenance IRQ
setup and hardware CPU interface switching.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/kvm/vgic/vgic-init.c | 32 ++++++++++++++++++++++++++------
 arch/arm64/kvm/vgic/vgic-v3.c   | 31 +++++++++++++++++++++----------
 arch/arm64/kvm/vgic/vgic.c      |  7 +++++++
 3 files changed, 54 insertions(+), 16 deletions(-)

diff --git a/arch/arm64/kvm/vgic/vgic-init.c b/arch/arm64/kvm/vgic/vgic-init.c
index c9991e24cb6b..13b3580afce0 100644
--- a/arch/arm64/kvm/vgic/vgic-init.c
+++ b/arch/arm64/kvm/vgic/vgic-init.c
@@ -803,12 +803,18 @@ void kvm_vgic_finalize_idregs(struct kvm *kvm)
 
 void kvm_vgic_cpu_up(void)
 {
+	if (is_pvm_mode())
+		return;
+
 	enable_percpu_irq(kvm_vgic_global_state.maint_irq, 0);
 }
 
 
 void kvm_vgic_cpu_down(void)
 {
+	if (is_pvm_mode())
+		return;
+
 	disable_percpu_irq(kvm_vgic_global_state.maint_irq);
 }
 
@@ -831,14 +837,12 @@ static irqreturn_t vgic_maintenance_handler(int irq, void *data)
 	return IRQ_HANDLED;
 }
 
-static struct gic_kvm_info *gic_kvm_info;
+static const struct gic_kvm_info *gic_kvm_info;
 
 void __init vgic_set_kvm_info(const struct gic_kvm_info *info)
 {
 	BUG_ON(gic_kvm_info != NULL);
-	gic_kvm_info = kmalloc_obj(*gic_kvm_info);
-	if (gic_kvm_info)
-		*gic_kvm_info = *info;
+	gic_kvm_info = kmemdup(info, sizeof(*info), GFP_KERNEL);
 }
 
 /**
@@ -850,6 +854,9 @@ void kvm_vgic_init_cpu_hardware(void)
 {
 	BUG_ON(preemptible());
 
+	if (is_pvm_mode())
+		return;
+
 	/*
 	 * We want to make sure the list registers start out clear so that we
 	 * only have the program the used registers.
@@ -870,9 +877,18 @@ void kvm_vgic_init_cpu_hardware(void)
  */
 int kvm_vgic_hyp_init(void)
 {
+	static const struct gic_kvm_info pvm_gic_info = {
+		.type = GIC_V3,
+		.no_maint_irq_mask = true,
+	};
 	bool has_mask;
 	int ret;
 
+	if (is_pvm_mode()) {
+		kfree(gic_kvm_info);
+		gic_kvm_info = &pvm_gic_info;
+	}
+
 	if (!gic_kvm_info)
 		return -ENODEV;
 
@@ -902,7 +918,10 @@ int kvm_vgic_hyp_init(void)
 		ret = vgic_v3_probe(gic_kvm_info);
 		if (!ret) {
 			static_branch_enable(&kvm_vgic_global_state.gicv3_cpuif);
-			kvm_info("GIC system register CPU interface enabled\n");
+			if (is_pvm_mode())
+				kvm_info("PVM: software GICv3 CPU interface enabled\n");
+			else
+				kvm_info("GIC system register CPU interface enabled\n");
 		}
 		break;
 	case GIC_V5:
@@ -915,7 +934,8 @@ int kvm_vgic_hyp_init(void)
 	kvm_vgic_global_state.maint_irq = gic_kvm_info->maint_irq;
 
 out_free:
-	kfree(gic_kvm_info);
+	if (gic_kvm_info != &pvm_gic_info)
+		kfree(gic_kvm_info);
 	gic_kvm_info = NULL;
 
 	if (ret)
diff --git a/arch/arm64/kvm/vgic/vgic-v3.c b/arch/arm64/kvm/vgic/vgic-v3.c
index 346bacb3198f..7ce26e500299 100644
--- a/arch/arm64/kvm/vgic/vgic-v3.c
+++ b/arch/arm64/kvm/vgic/vgic-v3.c
@@ -9,6 +9,7 @@
 #include <linux/string_choices.h>
 #include <kvm/arm_vgic.h>
 #include <asm/kvm_hyp.h>
+#include <asm/virt.h>
 #include <asm/kvm_mmu.h>
 #include <asm/kvm_asm.h>
 
@@ -497,6 +498,12 @@ void vgic_v3_reset(struct kvm_vcpu *vcpu)
 		vgic_v3->vgic_sre = 0;
 	}
 
+	if (is_pvm_mode()) {
+		vcpu->arch.vgic_cpu.num_id_bits = 0;
+		vcpu->arch.vgic_cpu.num_pri_bits = VGIC_PRI_BITS;
+		return;
+	}
+
 	vcpu->arch.vgic_cpu.num_id_bits = FIELD_GET(ICH_VTR_EL2_IDbits,
 						    vgic_ich_vtr());
 	vcpu->arch.vgic_cpu.num_pri_bits = FIELD_GET(ICH_VTR_EL2_PRIbits,
@@ -950,18 +957,21 @@ void vgic_v3_enable_cpuif_traps(void)
  */
 int vgic_v3_probe(const struct gic_kvm_info *info)
 {
-	u64 ich_vtr_el2;
-	bool has_v2;
+	bool has_v2 = false;
 	int ret;
 
-	has_v2 = kvm_call_hyp_ret(__vgic_v3_get_gic_config);
-	ich_vtr_el2 = vgic_ich_vtr();
+	if (!is_pvm_mode()) {
+		u64 ich_vtr_el2;
 
-	/*
-	 * The ListRegs field is 5 bits, but there is an architectural
-	 * maximum of 16 list registers. Just ignore bit 4...
-	 */
-	kvm_vgic_global_state.nr_lr = (ich_vtr_el2 & 0xf) + 1;
+		has_v2 = kvm_call_hyp_ret(__vgic_v3_get_gic_config);
+		ich_vtr_el2 = vgic_ich_vtr();
+
+		/*
+		 * The ListRegs field is 5 bits, but there is an architectural
+		 * maximum of 16 list registers. Ignore bit 4.
+		 */
+		kvm_vgic_global_state.nr_lr = (ich_vtr_el2 & 0xf) + 1;
+	}
 	kvm_vgic_global_state.can_emulate_gicv2 = false;
 
 	/* GICv4 support? */
@@ -1009,7 +1019,8 @@ int vgic_v3_probe(const struct gic_kvm_info *info)
 	if (has_v2)
 		static_branch_enable(&vgic_v3_has_v2_compat);
 
-	vgic_v3_enable_cpuif_traps();
+	if (!is_pvm_mode())
+		vgic_v3_enable_cpuif_traps();
 
 	kvm_vgic_global_state.vctrl_base = NULL;
 	kvm_vgic_global_state.type = VGIC_V3;
diff --git a/arch/arm64/kvm/vgic/vgic.c b/arch/arm64/kvm/vgic/vgic.c
index bea848c93a99..ad0c60840291 100644
--- a/arch/arm64/kvm/vgic/vgic.c
+++ b/arch/arm64/kvm/vgic/vgic.c
@@ -11,6 +11,7 @@
 #include <linux/nospec.h>
 
 #include <asm/kvm_hyp.h>
+#include <asm/virt.h>
 
 #include "vgic.h"
 
@@ -1195,6 +1196,9 @@ void kvm_vgic_load(struct kvm_vcpu *vcpu)
 {
 	const struct vgic_dist *dist = &vcpu->kvm->arch.vgic;
 
+	if (is_pvm_mode())
+		return;
+
 	if (unlikely(!irqchip_in_kernel(vcpu->kvm) || !vgic_initialized(vcpu->kvm))) {
 		if (has_vhe() && static_branch_unlikely(&kvm_vgic_global_state.gicv3_cpuif))
 			__vgic_v3_activate_traps(&vcpu->arch.vgic_cpu.vgic_v3);
@@ -1223,6 +1227,9 @@ void kvm_vgic_put(struct kvm_vcpu *vcpu)
 {
 	const struct vgic_dist *dist = &vcpu->kvm->arch.vgic;
 
+	if (is_pvm_mode())
+		return;
+
 	if (unlikely(!irqchip_in_kernel(vcpu->kvm) || !vgic_initialized(vcpu->kvm))) {
 		if (has_vhe() && static_branch_unlikely(&kvm_vgic_global_state.gicv3_cpuif))
 			__vgic_v3_deactivate_traps(&vcpu->arch.vgic_cpu.vgic_v3);
