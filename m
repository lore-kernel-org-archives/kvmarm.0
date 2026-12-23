Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.219
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996633;
	b=hlWPz/7Ro/ZsJigA/wWQQEX3F+oOJM7KbioZold5OOtVEQtxZakzEONtBYmsZOAGM0hU
	 4zdj14Dww3LgtZpDxEWwhNNf16JdwtMpJ4ydvA2dRgYCN7HT+gJwfclPN+LiiWPhSHODx
	 7HMg16UYdpWVRcuByqDuDkkT3uOE/fgkt2EFraMOTV8RuuhBWcB7q2GimVZP7bgvm9bVr
	 8nwwGA0UghzyhdI9zhC1NmXAqbSzQsWITkrLTAxM9MOY+G4yUM9jQEuf+KKIp/PUky7Nk
	 9w+lNNOZkgZOVL4G8tiRn0ts2ZIYN7xhHPkQc+LqwqxpICuWusHTah97Gb0otshKlKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996633;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=UNMSHSLTKqPrq1j2gwIGJht/yReqNz6wXGVn5MsGzWc=;
	b=2taZ019pPV6ZcXDmnEVW1MZcHrjOaoyZJtIgOcmkYp//71hWgjtzfZwHcbQMbMdFQaxS
	 0VlaTYSvLFrbl7RvbtH9YVonj2eUYtxZsgfFIfEvD3q1gfpktZNAl4Moe37l6cro/vw1X
	 yJho3v25SglR3TkakSRMXrXpTpKdRDdcAZDpZSneJ+Bj6r0VWBcMg00YKKviHpJKB46mb
	 8AIqzXmeJSj00CrozrdsEoeFFoKhaPq9MXJ3C+jNn0/A+XeMQjGJ5fYpeY300CdVfXRbJ
	 M27EcUKDViTfH7xP0Lw62IEbx4HI9CqFtBwl77BaHIkh3jPvhvjlTMFKRbO1LCAKCVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=gegT0HIX;
	arc=none smtp.remote-ip=113.46.200.219
Received: from canpmsgout04.his.huawei.com (canpmsgout04.his.huawei.com [113.46.200.219])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B371606A682
	for <kvmarm@lists.linux.dev>; Wed, 23 Dec 2026 03:30:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B371606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=gegT0HIX
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=UNMSHSLTKqPrq1j2gwIGJht/yReqNz6wXGVn5MsGzWc=;
	b=gegT0HIX+qIytC/D0D6ORQPKdiLWfMZy28pLbfaA/vDMGvX18n4sZ4wEEgZYqRCBoUBhl4ctv
	+fEmhyJ/zrVfiJZe4vdrEyKRr7VVnZtYlpADC5S6GCLfAaIW8J41uXHyhqgv4A3voGWeH/1AM+m
	SnXjhf7CZ001AHz8/vs3Xu4=
Received: from mail.maildlp.com (unknown [172.19.163.104])
	by canpmsgout04.his.huawei.com (SkyGuard) with ESMTPS id 4jvHXJ05nnz1prM0;
	Wed, 23 Dec 2026 11:28:48 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 5BD764057F;
	Wed, 23 Dec 2026 11:30:24 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:30:22 +0800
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
Subject: [RFC PATCH 09/86] KVM: arm64: pvm: Keep guest DAIF masks in the vCPU context
Date: Wed, 23 Dec 2026 11:28:17 +0800
Message-ID: <20261223032939.2588-10-jiangkunkun@huawei.com>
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

Copying the guest's DAIF into SPSR_EL1 would let the guest mask host
interrupts. At physical EL0, PSTATE.I and PSTATE.A can mask physical
IRQs and SErrors targeted at EL1 (Arm ARM, R_XBYXL).

Keep the guest's DAIF alongside the virtual mode in the vCPU and clear
DAIF in the hardware return state. Merge the saved masks back on exit
and when skipping an emulated instruction.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/include/asm/kvm_emulate.h | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/include/asm/kvm_emulate.h b/arch/arm64/include/asm/kvm_emulate.h
index 4d9b4924b516..55cde989e3c0 100644
--- a/arch/arm64/include/asm/kvm_emulate.h
+++ b/arch/arm64/include/asm/kvm_emulate.h
@@ -169,8 +169,12 @@ static __always_inline __u32 *vcpu_fpcr(struct kvm_vcpu *vcpu)
 	return &vcpu->arch.ctxt.fp_regs.fpcr;
 }
 
-/* Keep the virtual mode in memory, never in the EL0 target. */
-#define PVM_PSTATE_VIRT_MASK	(PSR_MODE_MASK | PSR_MODE32_BIT)
+/*
+ * Both guest modes run at EL0, where DAIF can mask exceptions targeted
+ * at the host's EL1. Keep the virtual mode and DAIF in the vCPU context
+ * and return to EL0t with DAIF cleared.
+ */
+#define PVM_PSTATE_VIRT_MASK	(PSR_MODE_MASK | PSR_MODE32_BIT | DAIF_MASK)
 
 /* A branch can set BTYPE on the host even though PVM hides FEAT_BTI. */
 static __always_inline u64 pvm_sanitize_pstate(u64 pstate)
