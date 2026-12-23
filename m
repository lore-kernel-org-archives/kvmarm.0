Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996666;
	b=BJ0jhvDbudPw1NvCu0Sag7b2/TVgLJythIO86ZTiTXybJtE/RwbXGsDBI+cT5RllRgBQ
	 o0jIRFWS8PGr26hNXDkfjNn2Sww0k7x3E7/hieQTGDFUMxJkyT4FJsAOx9oEIgFGWcBrj
	 r3uG40GZZMmfKHrZt4o4pZ3RTRPZQQcrC+rnkdRXFJeAuv7QTIRJmQdVaCdnp19nZ9VtA
	 1bmcGs4OyFgxGpoHkcJBWxf9v3sNHpkGmgWhxaS2jCqSjRf9C1OxQDbqoBRc3cVAxcOe7
	 R0bSS0RJe/PqwMyUmO7OGwv2SqWiBlG9MghgnSrAUR3cbe0t2781vJXAv1BPTErJqHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996666;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=hqOHv/P0FHiCZAJQztdCjU2cgx0iyj+79swf4PrNejk=;
	b=vaomNrE/RXltUgb27i7Pn+KnZ4nA62hUtNEmzIFyGdgvj6C0Vv3RJ1tsyOHqsrnPZ8FE
	 dURHi8EVfj2mqbNUOD3XM5Idkz3EDfXKLpMhwrdhGaMy1eyC8KkIzp+1HWN9LCd0OvkKz
	 t4C2wI9hqpFbUFt92gzS4jso/Cnpa+3ODqQPH8sR1/eE7Eb8Bi1vmqUbnzDA6JTAfWUVy
	 HuOCPzj5s9jF4ix2sRZhqSNkbz6NE34ugHz8biyhGYF6CKjBCONsCV1QWWGjttdN7lLWp
	 z2ofuz8gOgtQRxJ8VAsOEUmv3XFXVQk+O110yZRmoWrEmM/pwQ85EV0vh9WwBSmZ4IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=LfQGlLRC;
	arc=none smtp.remote-ip=113.46.200.226
Received: from canpmsgout11.his.huawei.com (canpmsgout11.his.huawei.com [113.46.200.226])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98764606A33F
	for <kvmarm@lists.linux.dev>; Wed, 23 Dec 2026 03:31:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98764606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=LfQGlLRC
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=hqOHv/P0FHiCZAJQztdCjU2cgx0iyj+79swf4PrNejk=;
	b=LfQGlLRCIod3Igi8mqTkFO5zafbHpBpAKI/1mliZYmekjBenVcrXyimPG8FoRyE4QQKYe26z/
	AOzxR2GkIPLnxuLta2KgqimEcPuHx/1RajZ0Rg9HdRaLcWxC1z1n3wJoHiedWVmLZPhbRrDoh5C
	sEf8QcIe+5rkV1UHCWHXK3o=
Received: from mail.maildlp.com (unknown [172.19.163.127])
	by canpmsgout11.his.huawei.com (SkyGuard) with ESMTPS id 4jvHY1401qzKmZQ;
	Wed, 23 Dec 2026 11:29:25 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 763A440561;
	Wed, 23 Dec 2026 11:31:03 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:31:01 +0800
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
Subject: [RFC PATCH 27/86] KVM: arm64: pvm: Emulate SCTLR_EL1
Date: Wed, 23 Dec 2026 11:28:35 +0800
Message-ID: <20261223032939.2588-28-jiangkunkun@huawei.com>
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

The shadow walker expects little-endian descriptors and both guest
modes run little-endian. SCTLR_EL1.A must stay clear as its alignment
checks would also apply to the host exit path (DDI0487M.c D24.2.174).

Clear EE, E0E and A on guest writes and treat the controls for BTI,
MTE, LS64, MOPS, SPECRES and FPMR as RES0. Reject a userspace restore
with any of these bits set, as PVM cannot honour that state.

Signed-off-by: Xiaodong Xie <xiexiaodong16@huawei.com>
Co-developed-by: Kunkun Jiang <jiangkunkun@huawei.com>
Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/kvm/sys_regs.c | 32 +++++++++++++++++++++++++++++++-
 1 file changed, 31 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
index a2467bc59760..d69d7491f579 100644
--- a/arch/arm64/kvm/sys_regs.c
+++ b/arch/arm64/kvm/sys_regs.c
@@ -635,6 +635,35 @@ static void get_access_mask(const struct sys_reg_desc *r, u64 *mask, u64 *shift)
 	}
 }
 
+/* PVM requires little-endian guests with A clear and hides these features. */
+#define PVM_SCTLR_UNSUPPORTED	(SCTLR_ELx_A | SCTLR_ELx_EE | SCTLR_EL1_E0E | \
+				 SCTLR_EL1_BT0 | SCTLR_EL1_BT1 | \
+				 SCTLR_EL1_ATA | SCTLR_EL1_ATA0 | \
+				 SCTLR_EL1_TCF_MASK | SCTLR_EL1_TCF0_MASK | \
+				 SCTLR_EL1_EnALS | SCTLR_EL1_EnASR | \
+				 SCTLR_EL1_EnAS0 | SCTLR_EL1_MSCEn | \
+				 SCTLR_EL1_EnRCTX | SCTLR_EL1_EnFPM)
+
+static bool pvm_access_sctlr(struct kvm_vcpu *vcpu,
+			     struct sys_reg_params *p,
+			     const struct sys_reg_desc *r)
+{
+	if (p->is_write)
+		p->regval &= ~PVM_SCTLR_UNSUPPORTED;
+
+	return access_rw(vcpu, p, r);
+}
+
+static int set_sctlr(struct kvm_vcpu *vcpu, const struct sys_reg_desc *r,
+		     u64 val)
+{
+	if (is_pvm_mode() && (val & PVM_SCTLR_UNSUPPORTED))
+		return -EINVAL;
+
+	__vcpu_assign_sys_reg(vcpu, r->reg, val);
+	return 0;
+}
+
 /*
  * Generic accessor for VM registers. Only called as long as HCR_EL2_TVM
  * is set. If the guest enables the MMU, we stop trapping the VM
@@ -3582,7 +3611,8 @@ static const struct sys_reg_desc sys_reg_descs[] = {
 	ID_UNALLOCATED(7,6),
 	ID_UNALLOCATED(7,7),
 
-	{ SYS_DESC(SYS_SCTLR_EL1), access_vm_reg, reset_val, SCTLR_EL1, 0x00C50078 },
+	{ SYS_DESC(SYS_SCTLR_EL1), access_vm_reg, reset_val, SCTLR_EL1, 0x00C50078,
+	  .set_user = set_sctlr, .pvm_access = pvm_access_sctlr },
 	{ SYS_DESC(SYS_ACTLR_EL1), access_actlr, reset_actlr, ACTLR_EL1 },
 	{ SYS_DESC(SYS_CPACR_EL1), NULL, reset_val, CPACR_EL1, 0 },
 	{ SYS_DESC(SYS_SCTLR2_EL1), access_vm_reg, reset_val, SCTLR2_EL1, 0,
