Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.217
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996750;
	b=mCDjbDFsSoGKgwZSI5F26CgcdUfZVqIB+WNufLaI8H/3Vq+LOt4uF407WsG2XWi3JnNJ
	 2u+p0pwPKAD5fjgyRi9fojUwjivsI4n6zkT/PhgOO3R4aUyh5Ybz0lmp+lGjosxxI8IGX
	 pQjsYgpUt9KDzfF84tU4BlTFU+79qm0fXTySOWgSEAQdSpjy1Mxpo9eiO/EZhVFkVCZsU
	 s8gAWBGHkFPv6mH35J1FWLXgoMMsw+31SVZKQesISM1LBJUFm+JcweCd9X3OqzpmUgdHQ
	 0/XYzhUHMWkrwl/3ASPu5H+9ecFO4uiNLo47kQu+e+EIYVrzSM1d2lYr9vPVaF62Cvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996750;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=FGyfSpcD/EYK0fm/jtoy84kQO59WzbJyXNqIYGMS1Mw=;
	b=OVFCQHMOvrtVufSyz1rmkkhyf/50EoU+xAH2yUNl/Y1ecXbFO3DjxsHcoXipnD/Skehf
	 TNnbXXr4HASxExxI4Rly0uh0GGTroZKhzWfJXP8O0nn/8FtH07gl7dFIZnYbWaLaDCDZC
	 ALMg8n4E4rqUvyG4g/26a1B6915WYLDDhQBoMAbbMhtuadggKXwNXY9SI9xrsOxHWhSv3
	 knbQVxgQfE+nObsbh1ZKfQ/zaZ+3jF6XbQ3oYf7M+HUPeuVAsunYq9/BJfnttNh3E4GR9
	 twVTpk9sS4eJiaeZIlRLs8q6hlOqymANjwnHsWycUUbgDkWsq5p67R/E5fJrklk5COw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b="0xds/ziH";
	arc=none smtp.remote-ip=113.46.200.217
Received: from canpmsgout02.his.huawei.com (canpmsgout02.his.huawei.com [113.46.200.217])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1509D606B6A7
	for <kvmarm@lists.linux.dev>; Wed, 23 Dec 2026 03:32:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1509D606B6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=0xds/ziH
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=FGyfSpcD/EYK0fm/jtoy84kQO59WzbJyXNqIYGMS1Mw=;
	b=0xds/ziHhA9TTVVh4cWmAtll3FKqjHf/zOSuwF7rsmiiC7EiQwQ5VQE4DIfgkI4KvKS1Iz25I
	FqzMAHIerhswebeKU1eYsKPinQWZWT6bBwtLxDMjXCsQs3OHCN66jrWiMuZ/OhqEsmcKZgGROMJ
	35I/pNqc3QmAy/rLbgJr/Nw=
Received: from mail.maildlp.com (unknown [172.19.162.197])
	by canpmsgout02.his.huawei.com (SkyGuard) with ESMTPS id 4jvHZH33vHzcZyX;
	Wed, 23 Dec 2026 11:30:31 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 270324057D;
	Wed, 23 Dec 2026 11:32:28 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:32:25 +0800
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
Subject: [RFC PATCH 66/86] KVM: arm64: pvm: Reject SError injection with a syndrome
Date: Wed, 23 Dec 2026 11:29:14 +0800
Message-ID: <20261223032939.2588-67-jiangkunkun@huawei.com>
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

On a host with RAS, KVM_GET_VCPU_EVENTS would set serror_has_esr even
though PVM cannot inject a syndrome supplied by userspace.

Hide KVM_CAP_ARM_INJECT_SERROR_ESR and clear serror_has_esr on read.
Reject a pending SError with a syndrome in KVM_SET_VCPU_EVENTS.
Userspace can still restore the pending state without a syndrome.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/kvm/arm.c   | 2 +-
 arch/arm64/kvm/guest.c | 7 ++++++-
 2 files changed, 7 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
index e9e0cbc5c026..4a99546f5dcb 100644
--- a/arch/arm64/kvm/arm.c
+++ b/arch/arm64/kvm/arm.c
@@ -529,7 +529,7 @@ int kvm_vm_ioctl_check_extension(struct kvm *kvm, long ext)
 		r = !is_pvm_mode() && kvm_supports_guest_pmuv3();
 		break;
 	case KVM_CAP_ARM_INJECT_SERROR_ESR:
-		r = cpus_have_final_cap(ARM64_HAS_RAS_EXTN);
+		r = !is_pvm_mode() && cpus_have_final_cap(ARM64_HAS_RAS_EXTN);
 		break;
 	case KVM_CAP_ARM_VM_IPA_SIZE:
 		r = get_kvm_ipa_limit();
diff --git a/arch/arm64/kvm/guest.c b/arch/arm64/kvm/guest.c
index df3af91c492a..a7bc61fb7407 100644
--- a/arch/arm64/kvm/guest.c
+++ b/arch/arm64/kvm/guest.c
@@ -762,7 +762,8 @@ int kvm_arch_vcpu_ioctl_set_sregs(struct kvm_vcpu *vcpu,
 int __kvm_arm_vcpu_get_events(struct kvm_vcpu *vcpu,
 			      struct kvm_vcpu_events *events)
 {
-	events->exception.serror_has_esr = cpus_have_final_cap(ARM64_HAS_RAS_EXTN);
+	events->exception.serror_has_esr = !is_pvm_mode() &&
+					 cpus_have_final_cap(ARM64_HAS_RAS_EXTN);
 	events->exception.serror_pending = (vcpu->arch.hcr_el2 & HCR_EL2_VSE) ||
 					   vcpu_get_flag(vcpu, NESTED_SERROR_PENDING);
 
@@ -800,6 +801,10 @@ int __kvm_arm_vcpu_set_events(struct kvm_vcpu *vcpu,
 	u64 esr = events->exception.serror_esr;
 	int ret = 0;
 
+	/* PVM can restore a pending SError, but exposes no RAS syndrome. */
+	if (is_pvm_mode() && serror_pending && has_esr)
+		return -EINVAL;
+
 	/*
 	 * EL2 injects an external abort only to complete a forwarded abort.
 	 * SError injection is forwarded.
