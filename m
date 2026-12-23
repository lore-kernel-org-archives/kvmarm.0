Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.224
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996673;
	b=45cJ+0UU/rW3RJifEJ8EgjcCmwmrBbLIpXZd2lnn7mI4pxPAr0yzlx6Lj+mfrWxTzp3k
	 9E1QTNMxW41u1zLYaWSeG6+VFRqwUJ91DE4Ut5NRdBm9cvICJTkozIRO+1jCcfKYeDIns
	 5uAlt93Qm7Kevp3ma5Q5xoOaCZYqAGVvRUAU4x/ujcAyHBTCk+xbQxdkpOktJCKfnkb3n
	 vMYaopmB1b9djAvPG3aIkp2BS/2ssI6bHx69ggpEITbUNQAAg/pjsFcKWcDYHDwswpOcV
	 IPbcSQhvIPVcXO58+drobG2vMMhZCJ8oxuAXYxO/Qw7soTwWLt79qqqDvqbhSzgBX4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996673;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=MRjUS7KlLb974qbg4kJwb09JLkD5cs1Hf6s2ftx0EnQ=;
	b=jEXCWy5nQlQH8gvP41Zgg2HsMqrRf4Ut9deSsQ3vtkbrmTiddy7m6xNSKOdj3KmcppcM
	 oYBWgfOlpK78+cPHPq4os8Aahi/f+ZJmen6zLD58jtSKncWg23lEuj2d3OpWwo7lMmAn9
	 dNbfbu1O8wm2vz7TcxaQNTMkbE5mtzR8b9Dw4ER7W/RYraDJvO5ExT6WLYAXvDZFj7VTU
	 1zMIusFdofx+XCxJNu4A8oEVmBP7wDrga6gdrPZU1uGXtqs1RtYdBEgfANmv0GAnMbMJa
	 0AoljHpy/WCpUP4sKmrD/l9VzFK2BbtUdgsBpVoY8eXxESeSIb5lL082ak1DD4tAKaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=EP7asr85;
	arc=none smtp.remote-ip=113.46.200.224
Received: from canpmsgout09.his.huawei.com (canpmsgout09.his.huawei.com [113.46.200.224])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E0E6606A33E
	for <kvmarm@lists.linux.dev>; Wed, 23 Dec 2026 03:31:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E0E6606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=EP7asr85
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=MRjUS7KlLb974qbg4kJwb09JLkD5cs1Hf6s2ftx0EnQ=;
	b=EP7asr85/IH5FhJDyV7OkWiB1rF18LnD+BgOSLkEX+Pe6ImSAAhHSBoWT5RToELIiI8bt2zBw
	7740IWWIp7bFtflnS3/aKOR3KqQf3magKMIYNZy3Dxabv58XIwRHM6byZsiUv8Z0vCq5FVC66ej
	dt6I6aW8J5poYKWRtlFSylA=
Received: from mail.maildlp.com (unknown [172.19.163.200])
	by canpmsgout09.his.huawei.com (SkyGuard) with ESMTPS id 4jvHY25rbQz1cyTN;
	Wed, 23 Dec 2026 11:29:26 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id BCA904056A;
	Wed, 23 Dec 2026 11:31:09 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:31:07 +0800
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
Subject: [RFC PATCH 30/86] KVM: arm64: pvm: Emulate thread and context ID registers
Date: Wed, 23 Dec 2026 11:28:38 +0800
Message-ID: <20261223032939.2588-31-jiangkunkun@huawei.com>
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

At physical EL0, a write to TPIDRRO_EL0 is undefined (DDI0487M.c
D24.2.207). Emulate writes from guest EL1 by updating the live
register, which KVM saves and restores with the vCPU user state.
Keep it read-only for guest EL0.

Use the vCPU context for CONTEXTIDR_EL1 and TPIDR_EL1.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/kvm/sys_regs.c | 28 +++++++++++++++++++++++++---
 1 file changed, 25 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
index 95449ebdebab..7d87f00f59fa 100644
--- a/arch/arm64/kvm/sys_regs.c
+++ b/arch/arm64/kvm/sys_regs.c
@@ -3335,6 +3335,25 @@ static bool access_sp_el0(struct kvm_vcpu *vcpu,
 	return true;
 }
 
+static bool access_tpidrro(struct kvm_vcpu *vcpu,
+			   struct sys_reg_params *p,
+			   const struct sys_reg_desc *r)
+{
+	if (p->is_write) {
+		/* TPIDRRO_EL0 is read-only at EL0. */
+		if (pvm_vcpu_in_user_ctxt(vcpu)) {
+			kvm_inject_undefined(vcpu);
+			return false;
+		}
+
+		write_sysreg_s(p->regval, SYS_TPIDRRO_EL0);
+	} else {
+		p->regval = read_sysreg_s(SYS_TPIDRRO_EL0);
+	}
+
+	return true;
+}
+
 /*
  * For historical (ahem ABI) reasons, KVM treated MIDR_EL1, REVIDR_EL1, and
  * AIDR_EL1 as "invariant" registers, meaning userspace cannot change them.
@@ -3797,8 +3816,10 @@ static const struct sys_reg_desc sys_reg_descs[] = {
 	{ SYS_DESC(SYS_ICC_IGRPEN0_EL1), undef_access },
 	{ SYS_DESC(SYS_ICC_IGRPEN1_EL1), undef_access },
 
-	{ SYS_DESC(SYS_CONTEXTIDR_EL1), access_vm_reg, reset_val, CONTEXTIDR_EL1, 0 },
-	{ SYS_DESC(SYS_TPIDR_EL1), NULL, reset_unknown, TPIDR_EL1 },
+	{ SYS_DESC(SYS_CONTEXTIDR_EL1), access_vm_reg, reset_val, CONTEXTIDR_EL1, 0,
+	  .pvm_access = access_rw },
+	{ SYS_DESC(SYS_TPIDR_EL1), NULL, reset_unknown, TPIDR_EL1,
+	  .pvm_access = access_rw },
 
 	{ SYS_DESC(SYS_ACCDATA_EL1), undef_access },
 
@@ -3868,7 +3889,8 @@ static const struct sys_reg_desc sys_reg_descs[] = {
 	{ SYS_DESC(SYS_POR_EL0), NULL, reset_unknown, POR_EL0,
 	  .visibility = s1poe_visibility },
 	{ SYS_DESC(SYS_TPIDR_EL0), NULL, reset_unknown, TPIDR_EL0 },
-	{ SYS_DESC(SYS_TPIDRRO_EL0), NULL, reset_unknown, TPIDRRO_EL0 },
+	{ SYS_DESC(SYS_TPIDRRO_EL0), NULL, reset_unknown, TPIDRRO_EL0,
+	  .pvm_access = access_tpidrro },
 	{ SYS_DESC(SYS_TPIDR2_EL0), undef_access },
 
 	{ SYS_DESC(SYS_SCXTNUM_EL0), undef_access },
