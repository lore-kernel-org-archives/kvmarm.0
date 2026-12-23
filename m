Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996675;
	b=jdQu6EtSGiPZKuPCPI0SFeMgtosIwbFvlhpQv7HLXp16903UnMI/TPjgxgvZRxUy3RsT
	 Zvhs5jDy9C7LrLaEbPxuvoxPq2+CC/Rycz2efSE8jmlMPG/K93uNtCH6T971T1Hxmu8vS
	 dUAxuEHzvPtZbTL+AI9OJsTdG0VGa5mqaW44CnRlNrish6tqjJJ+aVm1lHfEKMtArqWl7
	 pHBVsLsCA10LX+Yf8ujyr3u7MqylGx6g2LcvKRPxkbsHFvRXYwfiVDruu6q9rPGWtHFS0
	 QpnaTqaEX0y/deQRf8W3Q9dflWrYgNIlFq+IgO370Os5kmlv1nMaG9EE4nxiV8XuMyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996675;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=RiXTnjX5gK6FVG/ZlDMjPbiRvTi0n1rfklyz70dfP7I=;
	b=m/X8icEf9OoHdwLzbcISMSLmO77aMlIxHJbRuYhQqLh2bS0lycs+zKDJnyApSu/I/sy/
	 ZDEFz8f0dYN/U+03hcdaymUOJC1MfRVJzvuBLAmhXeDUhJi9fwukY2YuX03RONCC6hfAc
	 Vx43h7ztDn5OPTVSLZoFu8dZm7CBO1mS1qlTGHoScXicOSFcYX+T+WWLBqIGHSs1yhGlE
	 1O2pC0Hw/3ALMoYOAykknWTKG8mgUUZ5IUok898Qf5QpWEwBSJBx5rca+lwx5gBhJoI4L
	 H1Q3nh+UvIQ2o2JkKzV4Q6LgFdOOjsayk9BgEY+J3vymu9lSglsmz5Ao2PktCeinyRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=l07gnFTv;
	arc=none smtp.remote-ip=113.46.200.216
Received: from canpmsgout01.his.huawei.com (canpmsgout01.his.huawei.com [113.46.200.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A201606A33F
	for <kvmarm@lists.linux.dev>; Wed, 23 Dec 2026 03:31:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A201606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=l07gnFTv
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=RiXTnjX5gK6FVG/ZlDMjPbiRvTi0n1rfklyz70dfP7I=;
	b=l07gnFTvGcX18TZpRAjyBKDtvpsJDxRE0M0wB77VPDwOvdlyJxfrzLN38XSb5B64mfiyG/t9X
	KMA2UNLgVIHeujCR7gEeW2HpLGiX3ILPf7u2R9BqVsLs7sL7XOwEGlpUqfdPsPYADwTav4cJPQz
	HTAmOqvWIYo0zRlGOwSdrZ0=
Received: from mail.maildlp.com (unknown [172.19.162.140])
	by canpmsgout01.his.huawei.com (SkyGuard) with ESMTPS id 4jvHYL4ptKz1T4H4;
	Wed, 23 Dec 2026 11:29:42 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 2DD11202E6;
	Wed, 23 Dec 2026 11:31:12 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:31:09 +0800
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
Subject: [RFC PATCH 31/86] KVM: arm64: pvm: Stub guest debug register accesses
Date: Wed, 23 Dec 2026 11:28:39 +0800
Message-ID: <20261223032939.2588-32-jiangkunkun@huawei.com>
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

Linux resets the first breakpoint and watchpoint slots at boot even
when DebugVer is hidden. PVM does not load guest breakpoint or
watchpoint state, so treat those slots and MDSCR_EL1 as RAZ/WI. Inject
UNDEF for accesses to the remaining slots.

Ignore writes to OSLAR_EL1 and return zero on reads of OSLSR_EL1. Inject
UNDEF for accesses in the opposite direction (DDI0487M.c D24.3.27 and
D24.3.28).

Signed-off-by: Xiaodong Xie <xiexiaodong16@huawei.com>
Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/kvm/sys_regs.c | 50 ++++++++++++++++++++++++++++++---------
 1 file changed, 39 insertions(+), 11 deletions(-)

diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
index 7d87f00f59fa..6e20b9fbcfbc 100644
--- a/arch/arm64/kvm/sys_regs.c
+++ b/arch/arm64/kvm/sys_regs.c
@@ -955,6 +955,9 @@ static bool trap_oslar_el1(struct kvm_vcpu *vcpu,
 	if (!p->is_write)
 		return read_from_write_only(vcpu, p, r);
 
+	if (is_pvm_mode())
+		return ignore_write(vcpu, p);
+
 	kvm_debug_handle_oslar(vcpu, p->regval);
 	return true;
 }
@@ -966,6 +969,9 @@ static bool trap_oslsr_el1(struct kvm_vcpu *vcpu,
 	if (p->is_write)
 		return write_to_read_only(vcpu, p, r);
 
+	if (is_pvm_mode())
+		return read_zero(vcpu, p);
+
 	p->regval = __vcpu_sys_reg(vcpu, r->reg);
 	return true;
 }
@@ -1668,20 +1674,35 @@ static int set_pmcr(struct kvm_vcpu *vcpu, const struct sys_reg_desc *r,
 	return 0;
 }
 
+static bool pvm_access_dbg_wb(struct kvm_vcpu *vcpu,
+			      struct sys_reg_params *p,
+			      const struct sys_reg_desc *r)
+{
+	/* Linux resets the first slot even when DebugVer is hidden. */
+	if (r->CRm)
+		return undef_access(vcpu, p, r);
+
+	return trap_raz_wi(vcpu, p, r);
+}
+
 /* Silly macro to expand the DBG{BCR,BVR,WVR,WCR}n_EL1 registers in one go */
 #define DBG_BCR_BVR_WCR_WVR_EL1(n)					\
 	{ SYS_DESC(SYS_DBGBVRn_EL1(n)),					\
 	  trap_dbg_wb_reg, reset_dbg_wb_reg, 0, 0,			\
-	  get_dbg_wb_reg, set_dbg_wb_reg },				\
+	  get_dbg_wb_reg, set_dbg_wb_reg,				\
+	  .pvm_access = pvm_access_dbg_wb },				\
 	{ SYS_DESC(SYS_DBGBCRn_EL1(n)),					\
 	  trap_dbg_wb_reg, reset_dbg_wb_reg, 0, 0,			\
-	  get_dbg_wb_reg, set_dbg_wb_reg },				\
+	  get_dbg_wb_reg, set_dbg_wb_reg,				\
+	  .pvm_access = pvm_access_dbg_wb },				\
 	{ SYS_DESC(SYS_DBGWVRn_EL1(n)),					\
 	  trap_dbg_wb_reg, reset_dbg_wb_reg, 0, 0,			\
-	  get_dbg_wb_reg, set_dbg_wb_reg },				\
+	  get_dbg_wb_reg, set_dbg_wb_reg,				\
+	  .pvm_access = pvm_access_dbg_wb },				\
 	{ SYS_DESC(SYS_DBGWCRn_EL1(n)),					\
 	  trap_dbg_wb_reg, reset_dbg_wb_reg, 0, 0,			\
-	  get_dbg_wb_reg, set_dbg_wb_reg }
+	  get_dbg_wb_reg, set_dbg_wb_reg,				\
+	  .pvm_access = pvm_access_dbg_wb }
 
 #define PMU_SYS_REG(name)						\
 	SYS_DESC(SYS_##name), .reset = reset_pmu_reg,			\
@@ -3490,7 +3511,8 @@ static const struct sys_reg_desc sys_reg_descs[] = {
 	DBG_BCR_BVR_WCR_WVR_EL1(0),
 	DBG_BCR_BVR_WCR_WVR_EL1(1),
 	{ SYS_DESC(SYS_MDCCINT_EL1), trap_debug_regs, reset_val, MDCCINT_EL1, 0 },
-	{ SYS_DESC(SYS_MDSCR_EL1), trap_debug_regs, reset_val, MDSCR_EL1, 0 },
+	{ SYS_DESC(SYS_MDSCR_EL1), trap_debug_regs, reset_val, MDSCR_EL1, 0,
+	  .pvm_access = trap_raz_wi },
 	DBG_BCR_BVR_WCR_WVR_EL1(2),
 	DBG_BCR_BVR_WCR_WVR_EL1(3),
 	DBG_BCR_BVR_WCR_WVR_EL1(4),
@@ -3507,13 +3529,19 @@ static const struct sys_reg_desc sys_reg_descs[] = {
 	DBG_BCR_BVR_WCR_WVR_EL1(15),
 
 	{ SYS_DESC(SYS_MDRAR_EL1), trap_raz_wi },
-	{ SYS_DESC(SYS_OSLAR_EL1), trap_oslar_el1 },
+	{ SYS_DESC(SYS_OSLAR_EL1), trap_oslar_el1,
+	  .pvm_access = trap_oslar_el1 },
 	{ SYS_DESC(SYS_OSLSR_EL1), trap_oslsr_el1, reset_val, OSLSR_EL1,
-		OSLSR_EL1_OSLM_IMPLEMENTED, .set_user = set_oslsr_el1, },
-	{ SYS_DESC(SYS_OSDLR_EL1), trap_raz_wi },
-	{ SYS_DESC(SYS_DBGPRCR_EL1), trap_raz_wi },
-	{ SYS_DESC(SYS_DBGCLAIMSET_EL1), trap_raz_wi },
-	{ SYS_DESC(SYS_DBGCLAIMCLR_EL1), trap_raz_wi },
+		OSLSR_EL1_OSLM_IMPLEMENTED, .set_user = set_oslsr_el1,
+	  .pvm_access = trap_oslsr_el1 },
+	{ SYS_DESC(SYS_OSDLR_EL1), trap_raz_wi,
+	  .pvm_access = trap_raz_wi },
+	{ SYS_DESC(SYS_DBGPRCR_EL1), trap_raz_wi,
+	  .pvm_access = trap_raz_wi },
+	{ SYS_DESC(SYS_DBGCLAIMSET_EL1), trap_raz_wi,
+	  .pvm_access = trap_raz_wi },
+	{ SYS_DESC(SYS_DBGCLAIMCLR_EL1), trap_raz_wi,
+	  .pvm_access = trap_raz_wi },
 	{ SYS_DESC(SYS_DBGAUTHSTATUS_EL1), trap_dbgauthstatus_el1 },
 
 	{ SYS_DESC(SYS_MDCCSR_EL0), trap_raz_wi },
