Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996668;
	b=MG0QfMowYyhP4FyX/5gKqcEdpogGeyiKoXwg+H3cL7gdnnRWvM1sT6QGDYm2T+QXtbtR
	 THqVFq5NknKrgWHbeZ0Z8IEjyGaAcmu1rtbAnx2mmKQsUg0IFmtJStSHXWOBU5128kH70
	 PVU9AW7soj6UUHbahukE6D3Zf4Nd1lPu+UgHkGRQsbNFrLe1S23hlwfsPgALRh29WDMQ0
	 QQrb6JgXV5KlIqGbButzGY2Im2VnEg2leg6ImnyTVoDw/bfkkgS2IxMiK5mJG097RaKNQ
	 irr4heykF4Ik9RBun7Z/Qjc3/FmMuEp/bvJb7cHomMXps3wI8DVwJmc9Nn9fefS4NCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996668;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=bRRf7zC8xE/R2LC9eLiKkJhJXIJrWtRfsSlG1169FtE=;
	b=mrtPTQadMjiRvo/vkCGs3yeUrF/FI0r7/9n83JEGLK7Lo2sLXx5kQgy1vOEby4PomyT7
	 WQB/m+Tc9kNS4/rmtdNiS0qR+h4o9SUYMf/yq688XLHZ5a1gpf0yZJGiWdsIBby5zA+di
	 K+/h812dl9waczUa0NJYUtmLwB0aOqJMSiZ12AUGRYOYyhzIQX/BJYuoievEEMnL9dwtF
	 J1IIlysZ/5BkcZi2ZcvIu7EI07SD0GrrI7d1k2owRuIn0Kt2etQ4cjpjN/K0t+gmvXDzm
	 iIKH5mksZbQrd4Pf7dU8whpk9a5U+i9mKwssc+NmGNLdTiTowsSM5gMJ5vKc0X9J06g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=gkHDU+2w;
	arc=none smtp.remote-ip=113.46.200.226
Received: from canpmsgout11.his.huawei.com (canpmsgout11.his.huawei.com [113.46.200.226])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57C50606A31A
	for <kvmarm@lists.linux.dev>; Wed, 23 Dec 2026 03:31:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57C50606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=gkHDU+2w
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=bRRf7zC8xE/R2LC9eLiKkJhJXIJrWtRfsSlG1169FtE=;
	b=gkHDU+2wFDy9h8PiGPY3DVXrUat5x67fSg6Ys7wP6wM/1598r0hTjg3QiEYjRP3J8qGpODlYY
	6cWUWLaNQhOof4rzCk+TafTBbQCjt9i//Wgf2nQpoaphU6KQM7/iJBQnT3rt5s5QEduIscvEerd
	5oNixXBk9sPfJaY0DR+ZXw4=
Received: from mail.maildlp.com (unknown [172.19.163.163])
	by canpmsgout11.his.huawei.com (SkyGuard) with ESMTPS id 4jvHY356bCzKmSx;
	Wed, 23 Dec 2026 11:29:27 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 9EDF740563;
	Wed, 23 Dec 2026 11:31:05 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:31:03 +0800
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
Subject: [RFC PATCH 28/86] KVM: arm64: pvm: Emulate CPACR_EL1
Date: Wed, 23 Dec 2026 11:28:36 +0800
Message-ID: <20261223032939.2588-29-jiangkunkun@huawei.com>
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

Preserve CPACR_EL1.FPEN in the vCPU context so PVM can enforce the
guest's FP/SIMD permissions on entry.

PVM exposes neither SVE nor SME, so ZEN and SMEN are RES0
(DDI0487M.c D24.2.35). Clear both fields on guest writes and
userspace restore.

Signed-off-by: Xiaodong Xie <xiexiaodong16@huawei.com>
Co-developed-by: Kunkun Jiang <jiangkunkun@huawei.com>
Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/kvm/sys_regs.c | 26 +++++++++++++++++++++++++-
 1 file changed, 25 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
index d69d7491f579..f9a4d224e464 100644
--- a/arch/arm64/kvm/sys_regs.c
+++ b/arch/arm64/kvm/sys_regs.c
@@ -664,6 +664,29 @@ static int set_sctlr(struct kvm_vcpu *vcpu, const struct sys_reg_desc *r,
 	return 0;
 }
 
+static int set_cpacr(struct kvm_vcpu *vcpu, const struct sys_reg_desc *r,
+		     u64 val)
+{
+	/* ZEN and SMEN are RES0 because PVM exposes neither SVE nor SME. */
+	if (is_pvm_mode())
+		val &= ~(CPACR_EL1_ZEN_EL0EN | CPACR_EL1_ZEN_EL1EN |
+			 CPACR_EL1_SMEN_EL0EN | CPACR_EL1_SMEN_EL1EN);
+
+	__vcpu_assign_sys_reg(vcpu, r->reg, val);
+	return 0;
+}
+
+static bool pvm_access_cpacr(struct kvm_vcpu *vcpu,
+			     struct sys_reg_params *p,
+			     const struct sys_reg_desc *r)
+{
+	if (!p->is_write)
+		return access_rw(vcpu, p, r);
+
+	set_cpacr(vcpu, r, p->regval);
+	return true;
+}
+
 /*
  * Generic accessor for VM registers. Only called as long as HCR_EL2_TVM
  * is set. If the guest enables the MMU, we stop trapping the VM
@@ -3614,7 +3637,8 @@ static const struct sys_reg_desc sys_reg_descs[] = {
 	{ SYS_DESC(SYS_SCTLR_EL1), access_vm_reg, reset_val, SCTLR_EL1, 0x00C50078,
 	  .set_user = set_sctlr, .pvm_access = pvm_access_sctlr },
 	{ SYS_DESC(SYS_ACTLR_EL1), access_actlr, reset_actlr, ACTLR_EL1 },
-	{ SYS_DESC(SYS_CPACR_EL1), NULL, reset_val, CPACR_EL1, 0 },
+	{ SYS_DESC(SYS_CPACR_EL1), NULL, reset_val, CPACR_EL1, 0,
+	  .set_user = set_cpacr, .pvm_access = pvm_access_cpacr },
 	{ SYS_DESC(SYS_SCTLR2_EL1), access_vm_reg, reset_val, SCTLR2_EL1, 0,
 	  .visibility = sctlr2_visibility },
 
