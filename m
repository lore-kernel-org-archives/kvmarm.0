Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.219
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996663;
	b=vrX1X3RfhIlbJUj04GcL0H5/3ErJdfqqIClchYvTMZxwTH/zapzO9JnihzCRpemw1Kne
	 rKQfZtbcPXnhx512IJ9nMlVASl2E7TiuDMOqREYmIns7jzM5HrBkZ7w55zaNwzR+pOzCh
	 NE6BwSlgQ+nhhzbGHEsJQssIST45Xta2p0M2lw4nwdf32HvSt1V5z0/EIs2JXjutsZyOd
	 OZTJTYkqRa3alEKZFKCKyFzm2STu66wj686p+YdpOTCBg+AU2YOicMJDATSy7WRhhxyvU
	 Ig+/0zv1QV/RcishR3scpwF0U0naxErh9FZcnQDFgRqQl7LfWK03vXg9w5+Sc0mkI4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996663;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=OmLhk44bClY5NFK535S5ngAhBBL2hJMOjxC5BbHAhXI=;
	b=UxmMWtbYIyf7NRIUQsmEgNpgu1TFfEu6vsI2RGBf2RUUzu4j8VuuDh1YKzx46AICQ1E1
	 cF4ELMpDeJCntFPpaLjIqArtvARcl6aitETKE5IrS9cC++a7gwcmx1tKvrShfD/tbDrMo
	 I1vnIZU/rmMXiuZbhW+ubAPwplRB39NcI1QBqTvLe1fkKlxs2LnNWRIwTQqSV8m9o8ozh
	 juG9Ek5lL7gJ1Zhim+KWwuXKc5IZKlJFtbgFzRMyywbmifOZBNCDtoCg4SJMyZJU2xI5F
	 dBeRE0uaimLoylfRwQyHtdgQMUsrjBXcO3dwfpVi/oM/QN9bMLfQYJspkqkrAAmlx1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b="JoSus/xi";
	arc=none smtp.remote-ip=113.46.200.219
Received: from canpmsgout04.his.huawei.com (canpmsgout04.his.huawei.com [113.46.200.219])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 205E9606A338
	for <kvmarm@lists.linux.dev>; Wed, 23 Dec 2026 03:31:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 205E9606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=JoSus/xi
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=OmLhk44bClY5NFK535S5ngAhBBL2hJMOjxC5BbHAhXI=;
	b=JoSus/xij4pG47lxDmUt2JplfEnAQJn2yYQipPKvih7ldHJ0S2wMuBOXgIcgB5jFjwaWltlL/
	DKsyxnngI09tgFElk/nYA0TrM/IL5LS8PHeGYX94kmA0nSEQM9mjwGT4rDQH6R2H4zchBxost/R
	G5xecEWdU0ch1OvpiKyUrBg=
Received: from mail.maildlp.com (unknown [172.19.162.223])
	by canpmsgout04.his.huawei.com (SkyGuard) with ESMTPS id 4jvHY05w5tz1prM0;
	Wed, 23 Dec 2026 11:29:24 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 2810D4057B;
	Wed, 23 Dec 2026 11:31:01 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:30:59 +0800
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
Subject: [RFC PATCH 26/86] KVM: arm64: pvm: Emulate EL1 translation registers
Date: Wed, 23 Dec 2026 11:28:34 +0800
Message-ID: <20261223032939.2588-27-jiangkunkun@huawei.com>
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

From: Xiaodong Xie <xiexiaodong16@huawei.com>

The guest's TTBRs point to its own page tables while the hardware
TTBRs point to the shadow tables. Emulate TTBR0_EL1, TTBR1_EL1,
TCR_EL1 and MAIR_EL1 from the vCPU context used by the shadow MMU.

The shadow walker uses non-LPA2 descriptors and applies hierarchical
permissions. Clear TCR_EL1.DS, HPD0 and HPD1 on both guest writes and
userspace restore. PVM hides FEAT_HPDS, making HPD0 and HPD1 RES0
(DDI0487M.c D24.2.193).

Hide TCR2_EL1 from userspace as the shadow MMU has no guest TCR2_EL1
state to apply or restore.

Signed-off-by: Xiaodong Xie <xiexiaodong16@huawei.com>
Co-developed-by: Kunkun Jiang <jiangkunkun@huawei.com>
Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/kvm/sys_regs.c | 36 +++++++++++++++++++++++++++++++-----
 1 file changed, 31 insertions(+), 5 deletions(-)

diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
index aaa8ba000056..a2467bc59760 100644
--- a/arch/arm64/kvm/sys_regs.c
+++ b/arch/arm64/kvm/sys_regs.c
@@ -539,6 +539,28 @@ static bool access_rw(struct kvm_vcpu *vcpu,
 	return true;
 }
 
+static int set_tcr(struct kvm_vcpu *vcpu, const struct sys_reg_desc *r,
+		   u64 val)
+{
+	/* PVM uses non-LPA2 descriptors and applies hierarchical permissions. */
+	if (is_pvm_mode())
+		val &= ~(TCR_EL1_DS | TCR_EL1_HPD0 | TCR_EL1_HPD1);
+
+	__vcpu_assign_sys_reg(vcpu, r->reg, val);
+	return 0;
+}
+
+static bool pvm_access_tcr(struct kvm_vcpu *vcpu,
+			  struct sys_reg_params *p,
+			  const struct sys_reg_desc *r)
+{
+	if (!p->is_write)
+		return access_rw(vcpu, p, r);
+
+	set_tcr(vcpu, r, p->regval);
+	return true;
+}
+
 static int set_vbar(struct kvm_vcpu *vcpu, const struct sys_reg_desc *r,
 		    u64 val)
 {
@@ -3112,7 +3134,7 @@ static unsigned int s1poe_el2_visibility(const struct kvm_vcpu *vcpu,
 static unsigned int tcr2_visibility(const struct kvm_vcpu *vcpu,
 				    const struct sys_reg_desc *rd)
 {
-	if (kvm_has_tcr2(vcpu->kvm))
+	if (!is_pvm_mode() && kvm_has_tcr2(vcpu->kvm))
 		return 0;
 
 	return REG_HIDDEN;
@@ -3573,9 +3595,12 @@ static const struct sys_reg_desc sys_reg_descs[] = {
 	{ SYS_DESC(SYS_TRFCR_EL1), undef_access },
 	{ SYS_DESC(SYS_SMPRI_EL1), undef_access },
 	{ SYS_DESC(SYS_SMCR_EL1), undef_access },
-	{ SYS_DESC(SYS_TTBR0_EL1), access_vm_reg, reset_unknown, TTBR0_EL1 },
-	{ SYS_DESC(SYS_TTBR1_EL1), access_vm_reg, reset_unknown, TTBR1_EL1 },
-	{ SYS_DESC(SYS_TCR_EL1), access_vm_reg, reset_val, TCR_EL1, 0 },
+	{ SYS_DESC(SYS_TTBR0_EL1), access_vm_reg, reset_unknown, TTBR0_EL1,
+	  .pvm_access = access_rw },
+	{ SYS_DESC(SYS_TTBR1_EL1), access_vm_reg, reset_unknown, TTBR1_EL1,
+	  .pvm_access = access_rw },
+	{ SYS_DESC(SYS_TCR_EL1), access_vm_reg, reset_val, TCR_EL1, 0,
+	  .set_user = set_tcr, .pvm_access = pvm_access_tcr },
 	{ SYS_DESC(SYS_TCR2_EL1), access_vm_reg, reset_val, TCR2_EL1, 0,
 	  .visibility = tcr2_visibility },
 
@@ -3648,7 +3673,8 @@ static const struct sys_reg_desc sys_reg_descs[] = {
 	{ PMU_SYS_REG(PMMIR_EL1), .access = access_pmmir, .reset = NULL,
 	  .get_user = get_pmmir, .set_user = set_pmmir },
 
-	{ SYS_DESC(SYS_MAIR_EL1), access_vm_reg, reset_unknown, MAIR_EL1 },
+	{ SYS_DESC(SYS_MAIR_EL1), access_vm_reg, reset_unknown, MAIR_EL1,
+	  .pvm_access = access_rw },
 	{ SYS_DESC(SYS_PIRE0_EL1), NULL, reset_unknown, PIRE0_EL1,
 	  .visibility = s1pie_visibility },
 	{ SYS_DESC(SYS_PIR_EL1), NULL, reset_unknown, PIR_EL1,
