Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996783;
	b=Nb5Wy3hkqNEJgiFFponNZOmuN4nbSpeR0IzLFvtjhSzxC1l2zHp4Sz85PDB0JQQxcTd1
	 wWSrGmhdkaalsDMWsriSn2aoa5+47egK1tdUoXT4bfU3Z2clLsnZ+Orkt4VB5WcOuBaQU
	 NJJqM2uIbHWCM0oeQt/QMN98L94YT0gPRlRMTLQZDwDzu2jI4lu1Rv/MJr6tx/U9Fj/j0
	 SvJCrL5/DommUQKs8o7PBG4aCnjvBK3v8Vk/qEjiUPPJYOVLSc9W7qAzM1O14G1QIoArC
	 Iua+UV+0QALNqv9yxreoE2mmwUdE5o73GIHfrlyUhRHXaSidtc6oT+ZUm1DSWgaz0sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996783;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=P5jiFIQH/iAT/vELNykZTxfoKLaRwjVbIfdrpM5nKpQ=;
	b=jrXKdPPuCfPL5WeOu7PzTfPEjZAo+blA791aa3X0wr6aCg6Ya2jnv7ygRyxzwdK+Aft5
	 U1MBTTjkQKpALnH6/BBTvZFVduJG22GmIOKUqUK3j7+5X/mSJGwQnUcG9sot81WH9hs2R
	 tFY46jFcpbhtnRdPrATQo0Se+5znnxAmn2N0+vJjZLLf7OLQeKu+SvF2ZDfbOCRZUgL+8
	 gghlsnz+Eclq0CwKnPZM/xjlHlz2STd04SjZ/41ToAIoq63d3wlCW2RdHgTgrCvejpoog
	 s2QcYsaBuWPbK0uUz9ywbew8vMeZ1UGOL/H3X8uUFPACzrXFtcGubT6ifrqGBIrdlJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=Q23lzAK1;
	arc=none smtp.remote-ip=113.46.200.225
Received: from canpmsgout10.his.huawei.com (canpmsgout10.his.huawei.com [113.46.200.225])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F6C6606ADD9
	for <kvmarm@lists.linux.dev>; Wed, 23 Dec 2026 03:33:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F6C6606ADD9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=Q23lzAK1
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=P5jiFIQH/iAT/vELNykZTxfoKLaRwjVbIfdrpM5nKpQ=;
	b=Q23lzAK1DEsSUd3dGBICml7FTsetnZXVjwbb7IQJ84FqIzBEnpYoBP/SVaW2R86/PdUkB6BuS
	SlU39ZsOyK0phJ5W4v+2Xv/WePl+A1u6wfTkDr1lutUArKCbfQnFcwMM/ED2K8V+xY5AmkZiQbT
	ruqPpsqDv2hjeyP6nt/HTN4=
Received: from mail.maildlp.com (unknown [172.19.163.163])
	by canpmsgout10.his.huawei.com (SkyGuard) with ESMTPS id 4jvHbJ1Cprz1K99M;
	Wed, 23 Dec 2026 11:31:24 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 9DEE440563;
	Wed, 23 Dec 2026 11:33:00 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:32:58 +0800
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
Subject: [RFC PATCH 81/86] KVM: arm64: pvm: Preserve global mappings on guest ASID invalidation
Date: Wed, 23 Dec 2026 11:29:29 +0800
Message-ID: <20261223032939.2588-82-jiangkunkun@huawei.com>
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

ASIDE1 and ASIDE1IS cover matching intermediate translations and
non-global leaf entries (DDI0487M.c C5.5.10 and C5.5.11). PVM
currently discards all user and kernel shadows for either instruction.

Walk only the user roots matching the guest ASID at the width selected
by each context. Kernel roots can be shared across ASIDs, so inspect
them all. In either case, preserve only leaves known to represent
global guest mappings.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/kvm/pvm/mmu.c  | 25 +++++++++++++++++++++++++
 arch/arm64/kvm/pvm/mmu.h  |  1 +
 arch/arm64/kvm/pvm/tlbi.c |  2 ++
 3 files changed, 28 insertions(+)

diff --git a/arch/arm64/kvm/pvm/mmu.c b/arch/arm64/kvm/pvm/mmu.c
index febc8d859822..887e1c1ad74f 100644
--- a/arch/arm64/kvm/pvm/mmu.c
+++ b/arch/arm64/kvm/pvm/mmu.c
@@ -864,6 +864,31 @@ static void pvm_unmap_selected(struct kvm_pvm_mmu *mmu, u64 addr, u64 size,
 		pvm_unmap_mmu(mmu, false);
 }
 
+void kvm_pvm_unmap_shadow_asid(struct kvm *kvm, u16 asid)
+{
+	struct kvm_arch *arch = &kvm->arch;
+	size_t i;
+
+	lockdep_assert_held_write(&kvm->mmu_lock);
+	arch->invalidating++;
+	arch->invalidate_seq++;
+	for (i = 0; i < arch->suser_mmus_size; i++) {
+		struct kvm_pvm_mmu *user = arch->suser_mmus[i];
+
+		if (pvm_asid_matches(user, asid) && user->mmu.pgt)
+			pvm_unmap_selected(user, 0, BIT_ULL(user->mmu.pgt->ia_bits),
+					   KVM_PGTABLE_PROT_PVM_GLOBAL);
+	}
+	/* Scan all kernel roots conservatively and preserve proven globals. */
+	for (i = 0; i < arch->skern_mmus_size; i++) {
+		pvm_unmap_selected(arch->skern_mmus[i], PVM_SHADOW_S1_KERNEL_BASE,
+				   BIT_ULL(PVM_GKERNEL_VA_BITS),
+				   KVM_PGTABLE_PROT_PVM_GLOBAL);
+	}
+	arch->invalidate_seq++;
+	arch->invalidating--;
+}
+
 void kvm_pvm_unmap_shadow_va(struct kvm *kvm, u64 addr, u16 asid)
 {
 	struct kvm_arch *arch = &kvm->arch;
diff --git a/arch/arm64/kvm/pvm/mmu.h b/arch/arm64/kvm/pvm/mmu.h
index 3cd9ba7a119e..097f088e0bb6 100644
--- a/arch/arm64/kvm/pvm/mmu.h
+++ b/arch/arm64/kvm/pvm/mmu.h
@@ -118,6 +118,7 @@ void kvm_pvm_destroy_mmu(struct kvm *kvm);
 void kvm_pvm_unmap_all(struct kvm *kvm, bool may_block);
 void kvm_pvm_unmap_shadows(struct kvm *kvm, bool may_block);
 void kvm_pvm_unmap_shadow_range(struct kvm *kvm, u64 addr, u64 size);
+void kvm_pvm_unmap_shadow_asid(struct kvm *kvm, u16 asid);
 void kvm_pvm_unmap_shadow_va(struct kvm *kvm, u64 addr, u16 asid);
 int kvm_pvm_vcpu_select_mmu(struct kvm_vcpu *vcpu, bool may_block);
 int kvm_pvm_select_private_kernel(struct kvm_vcpu *vcpu, unsigned long shadow_seq,
diff --git a/arch/arm64/kvm/pvm/tlbi.c b/arch/arm64/kvm/pvm/tlbi.c
index a53f1403e760..addd5b1d955f 100644
--- a/arch/arm64/kvm/pvm/tlbi.c
+++ b/arch/arm64/kvm/pvm/tlbi.c
@@ -263,6 +263,8 @@ int kvm_pvm_emulate_tlbi(struct kvm_vcpu *vcpu, u32 insn)
 		kvm_pvm_unmap_shadow_range(vcpu->kvm, addr, PAGE_SIZE);
 		break;
 	case PVM_TLBI_ASID:
+		kvm_pvm_unmap_shadow_asid(vcpu->kvm, val >> 48);
+		break;
 	case PVM_TLBI_ALL:
 	default:
 		kvm_pvm_unmap_shadows(vcpu->kvm, true);
