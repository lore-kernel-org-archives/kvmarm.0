Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.217
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996670;
	b=SZddeQ52siwQzgB3thRKtci4rrChrx9Fc1wLoDkdMVcyGrgSYEi4V3/1UkSK+H+TV/t0
	 RY9mC7tDD5zlFG5DNXYQQi+NFqe/FF2THL9QaockpKvIOB37pdR4so5p7DfWUeQDfacEc
	 qc00U9+DVL4d02yfqAk/ZvXlD1IC7g6ejGcLdSF2zyg9eD2GmibWLkXEHZaGeN7ax6Pg5
	 sN48xS93yLk/GByGI+hWjRC9+SFr5T9m2jOkpn8S5GQrI/inpOcXRGS+sxU5LT+dt6yJ1
	 z7t+Za2n7305Rpqew7F2MKZ9+BGkWU3V1J6vmxx0wC6dgznBo8ZU0JN0jWypAsCYemA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996670;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=s5NxGzoUCrDiEsQ6G3a6iPcFeIzz90cDK5TF0gbmw5k=;
	b=tXhrUeNA/5Ig8UDmFazpm4mr5+jeDiK7TJUaeBjSd9NSzTjtCE7q+pDgkXBhKzp9Yp2X
	 MRpRrZzz6VDDL5TkMaJdb5IQx7bYV66wsFAnBms2zo5KtDWo7fSvc3no3TtORquXdke4O
	 UEEi6GtqjBWo5K2TsHcvBlDEKciWBq1S3dttUpqdA4gd6I//PCXLNKUJsvyRDxK2/IMG0
	 Jaw9oJnLkU4tQDtSuRz6dozJ/OPgryPxTeXOt4pqV7bHrt/mTXRskd0h5JZ2ABaDpknGb
	 oLQE7+crtkRz6pl1M6sf8/nXBMAhdSew4hjno9m9WPNtrVv6hr9PgMr1wWBmFTsKTmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=UdSy9sC5;
	arc=none smtp.remote-ip=113.46.200.217
Received: from canpmsgout02.his.huawei.com (canpmsgout02.his.huawei.com [113.46.200.217])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D2ED606A31A
	for <kvmarm@lists.linux.dev>; Wed, 23 Dec 2026 03:31:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D2ED606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=UdSy9sC5
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=s5NxGzoUCrDiEsQ6G3a6iPcFeIzz90cDK5TF0gbmw5k=;
	b=UdSy9sC5xknbtSRYMYHQLkrtYulpbFuqrqhLYuZkB33bax3BcxVjK3rBhDeMz9xiLvJ35360o
	G4ntp/eco8+Y0LmgECfmPMDnqmfUIDyOxgXKWwrJ+llO1z9r1sj+0MpcKVWKiwuPghwwUU8r/gr
	SUxXx2SDPR2iXZcwaKh2OVE=
Received: from mail.maildlp.com (unknown [172.19.162.140])
	by canpmsgout02.his.huawei.com (SkyGuard) with ESMTPS id 4jvHXl0m8czcZyX;
	Wed, 23 Dec 2026 11:29:11 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id CA80F202E6;
	Wed, 23 Dec 2026 11:31:07 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:31:05 +0800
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
Subject: [RFC PATCH 29/86] KVM: arm64: pvm: Emulate cache discovery and maintenance operations
Date: Wed, 23 Dec 2026 11:28:37 +0800
Message-ID: <20261223032939.2588-30-jiangkunkun@huawei.com>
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

The cache selected with CSSELR_EL1 determines what the guest reads
from CCSIDR_EL1. Reuse KVM's accessors for both registers and
CLIDR_EL1 so they describe the same cache topology.

DC CISW, CSW and ISW select a physical cache line by set and way
(DDI0487M.c C5.3.20, C5.3.24 and C5.3.36). The guest shares the host
caches and hardware SCTLR_EL1.C stays set even when the guest disables
caching. There is no guest-owned cache to clean or invalidate on a guest
power transition. Retire these instructions without cache maintenance.

Handle IC IALLU and IALLUIS by invalidating the shared instruction cache
to the point of unification (DDI0487M.c C5.3.39 and C5.3.40).

Signed-off-by: Xiaodong Xie <xiexiaodong16@huawei.com>
Co-developed-by: Kunkun Jiang <jiangkunkun@huawei.com>
Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/kvm/sys_regs.c | 39 ++++++++++++++++++++++++++++++++-------
 1 file changed, 32 insertions(+), 7 deletions(-)

diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
index f9a4d224e464..95449ebdebab 100644
--- a/arch/arm64/kvm/sys_regs.c
+++ b/arch/arm64/kvm/sys_regs.c
@@ -583,6 +583,18 @@ static bool pvm_access_vbar(struct kvm_vcpu *vcpu,
 	return true;
 }
 
+/* PVM guest kernel IC IALLU and IALLUIS, on the shared instruction cache */
+static bool pvm_access_ic_iallu(struct kvm_vcpu *vcpu,
+				struct sys_reg_params *p,
+				const struct sys_reg_desc *r)
+{
+	if (!p->is_write)
+		return read_from_write_only(vcpu, p, r);
+
+	icache_inval_all_pou();
+	return true;
+}
+
 /*
  * See note at ARMv7 ARM B1.14.4 (TL;DR: S/W ops are not easily virtualized).
  */
@@ -599,8 +611,11 @@ static bool access_dcsw(struct kvm_vcpu *vcpu,
 	 * be done by firmware, knowing that there is only a single
 	 * CPU left in the system, and certainly not from non-secure
 	 * software).
+	 *
+	 * PVM keeps the physical caches enabled across guest cache
+	 * state changes. Retire Set/Way without maintaining the cache.
 	 */
-	if (!cpus_have_final_cap(ARM64_HAS_STAGE2_FWB))
+	if (!cpus_have_final_cap(ARM64_HAS_STAGE2_FWB) && !is_pvm_mode())
 		kvm_set_way_flush(vcpu);
 
 	return true;
@@ -3791,11 +3806,14 @@ static const struct sys_reg_desc sys_reg_descs[] = {
 
 	{ SYS_DESC(SYS_CNTKCTL_EL1), NULL, reset_val, CNTKCTL_EL1, 0},
 
-	{ SYS_DESC(SYS_CCSIDR_EL1), access_ccsidr },
+	{ SYS_DESC(SYS_CCSIDR_EL1), access_ccsidr,
+	  .pvm_access = access_ccsidr },
 	{ SYS_DESC(SYS_CLIDR_EL1), access_clidr, reset_clidr, CLIDR_EL1,
-	  .set_user = set_clidr, .val = ~CLIDR_EL1_RES0 },
+	  .set_user = set_clidr, .val = ~CLIDR_EL1_RES0,
+	  .pvm_access = access_clidr },
 	IMPLEMENTATION_ID(AIDR_EL1, GENMASK_ULL(63, 0)),
-	{ SYS_DESC(SYS_CSSELR_EL1), access_csselr, reset_unknown, CSSELR_EL1 },
+	{ SYS_DESC(SYS_CSSELR_EL1), access_csselr, reset_unknown, CSSELR_EL1,
+	  .pvm_access = access_csselr },
 	ID_FILTERED(CTR_EL0, ctr_el0,
 		    CTR_EL0_DIC_MASK |
 		    CTR_EL0_IDC_MASK |
@@ -4495,7 +4513,12 @@ static struct sys_reg_desc sys_insn_descs[] = {
 	  .pvm_access = access_spsel },
 	{ SYS_DESC(SYS_SPSel_EL1), undef_access,
 	  .pvm_access = access_spsel },
-	{ SYS_DESC(SYS_DC_ISW), access_dcsw },
+	{ SYS_DESC(SYS_IC_IALLUIS), undef_access,
+	  .pvm_access = pvm_access_ic_iallu },
+	{ SYS_DESC(SYS_IC_IALLU), undef_access,
+	  .pvm_access = pvm_access_ic_iallu },
+	{ SYS_DESC(SYS_DC_ISW), access_dcsw,
+	  .pvm_access = access_dcsw },
 	{ SYS_DESC(SYS_DC_IGSW), access_dcgsw },
 	{ SYS_DESC(SYS_DC_IGDSW), access_dcgsw },
 
@@ -4507,10 +4530,12 @@ static struct sys_reg_desc sys_insn_descs[] = {
 	SYS_INSN(AT_S1E1WP, handle_at_s1e01),
 	SYS_INSN(AT_S1E1A, handle_at_s1e01),
 
-	{ SYS_DESC(SYS_DC_CSW), access_dcsw },
+	{ SYS_DESC(SYS_DC_CSW), access_dcsw,
+	  .pvm_access = access_dcsw },
 	{ SYS_DESC(SYS_DC_CGSW), access_dcgsw },
 	{ SYS_DESC(SYS_DC_CGDSW), access_dcgsw },
-	{ SYS_DESC(SYS_DC_CISW), access_dcsw },
+	{ SYS_DESC(SYS_DC_CISW), access_dcsw,
+	  .pvm_access = access_dcsw },
 	{ SYS_DESC(SYS_DC_CIGSW), access_dcgsw },
 	{ SYS_DESC(SYS_DC_CIGDSW), access_dcgsw },
 
