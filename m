Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996794;
	b=4I+YX6rDIGIHeHHZreawSLJ0ns1i/qXKGs9HJ4KHxudjzIfryOQTb81mxWJgIB7CoAPg
	 bgdQpzmZuo80Xw5tSxmehin8304bfJtAHTBev5E86bWP9UloZmbXF9at9ow+g5xP/4L/i
	 EJ6soOC/JuMm6ZxGl5olqny136rcuq+8ad7WNMNgkOiZ2KcOX5U4o9gYNYbgcD8mWf34I
	 RHCpv22Ms9cSRgOLSSdTxjxlyWoX9O3HieodHQnReMPBroqPbWN69hOAcT7mhDSO2Yh0b
	 P3OtN7FrOfNuX+HSPGNqEav66ABGUKoJ+AnOKxvsEifr8GYoTFwz53vhGEQ3SEh7FYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996794;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=AHVhPDiL1Rc68GCZ8wBfQ+jlJWsIW1gCAp6NNthz9Is=;
	b=KmOaVTCTdJw2966/uDecWAj0Vv0XpoU0zjp35L+blEY4qovc4ZvaRDVz5N8a7TbfiKVP
	 n7bzba+U3yMxga9SqJ+8d154WthAVG6akBsV04DyAdT1hwrH3SVMBfAl94zXNzwu38pJu
	 qRdm5Uvsa5IElUXdISBWf6n0lDR86Skr3I/n+mH4rhAd1AJfJlCiaLbIuVAmJKPmv+LHv
	 YS8nBtEosUFTDAQFuLhJmS2NyayF0bbtADuWJqCs+vcRIwJjsBuLqzMeQWENhu8wMg8kS
	 XNkhLLVrfPiyookAIcsVMut/TTM1E2CsVj52QO/Bjuqmj6MbB+boM2Ia+7YZaCTM2Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=bOz5ANx6;
	arc=none smtp.remote-ip=113.46.200.220
Received: from canpmsgout05.his.huawei.com (canpmsgout05.his.huawei.com [113.46.200.220])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 764A460A3834
	for <kvmarm@lists.linux.dev>; Wed, 23 Dec 2026 03:33:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 764A460A3834
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=bOz5ANx6
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=AHVhPDiL1Rc68GCZ8wBfQ+jlJWsIW1gCAp6NNthz9Is=;
	b=bOz5ANx6Q+ANUKgfIaeISQOxPQf0mLRAPYXjVmpOIlDfxeczBKoNPgPG3CVGWAEmMlB9tI8Z4
	xACxwExym5A7Asf58NEYYB/HkNBngvk9te7FNPh/6Inv3u3JXbEFoIjiNuSfTTlXAsWpQw+YYWD
	U18538lZ97xdBwlJoy/N5wc=
Received: from mail.maildlp.com (unknown [172.19.162.144])
	by canpmsgout05.his.huawei.com (SkyGuard) with ESMTPS id 4jvHbY5sG1z12LDM;
	Wed, 23 Dec 2026 11:31:37 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 6A63740538;
	Wed, 23 Dec 2026 11:33:11 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:33:09 +0800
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
Subject: [RFC PATCH 86/86] KVM: arm64: pvm: Limit TLB maintenance after a shadow leaf fault
Date: Wed, 23 Dec 2026 11:29:34 +0800
Message-ID: <20261223032939.2588-87-jiangkunkun@huawei.com>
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

Relaxing permissions on a guest kernel page invalidates the faulting
VA. The subsequent context flush in pvm_vm_mem_abort() is redundant if
the kernel run root is unchanged.

Compare the last PGD entry in the kernel run root before replacing it.
A change there can affect the entire subtree. Keep the context flush
in that case and on -EAGAIN, where the outcome of the update is
uncertain.

Otherwise, invalidate only the faulting VA unless the permission
update has already done so.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/kvm/mmu.c | 22 ++++++++++++++++------
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
index e0d4b257184f..023786c5d9dc 100644
--- a/arch/arm64/kvm/mmu.c
+++ b/arch/arm64/kvm/mmu.c
@@ -27,6 +27,7 @@
 
 #include "trace.h"
 #include "pvm/mmu.h"
+#include "pvm/tlbi.h"
 
 static struct kvm_pgtable *hyp_pgtable;
 static DEFINE_MUTEX(kvm_hyp_pgd_mutex);
@@ -2504,12 +2505,21 @@ static int pvm_vm_mem_abort(const struct kvm_s2_fault_desc *s2fd)
 		kvm_pvm_rmap_check(s2fd->mmu, addr, gfn);
 	kvm_pvm_rmap_end(s2fd->mmu);
 
-	if (s2fd->s1 && kvm_pvm_is_kernel_va(addr) && !ret)
-		kvm_pvm_set_kern_pgd(vcpu->arch.skern_mmu,
-				     READ_ONCE(pgt->pgd[PTRS_PER_PGD - 1]));
-	if ((!ret || ret == -EAGAIN) &&
-	    (!tlb_flushed || (s2fd->s1 && kvm_pvm_is_kernel_va(addr))))
-		kvm_call_hyp(__kvm_tlb_flush_vmid, s2fd->mmu);
+	if (!ret || ret == -EAGAIN) {
+		bool root_changed = false;
+
+		if (s2fd->s1 && kvm_pvm_is_kernel_va(addr) && !ret) {
+			struct kvm_pvm_mmu *mmu = vcpu->arch.skern_mmu;
+			kvm_pte_t entry = READ_ONCE(pgt->pgd[PTRS_PER_PGD - 1]);
+
+			root_changed = pgd_val(READ_ONCE(mmu->kern_pgd[PTRS_PER_PGD - 1])) != entry;
+			kvm_pvm_set_kern_pgd(mmu, entry);
+		}
+		if (root_changed || ret == -EAGAIN)
+			kvm_call_hyp(__kvm_tlb_flush_vmid, s2fd->mmu);
+		else if (!tlb_flushed)
+			kvm_pvm_flush_shadow_tlb_ipa(s2fd->mmu, addr, 3);
+	}
 out_unlock:
 	kvm_release_faultin_page(kvm, s2vi.page, !!ret, prot & KVM_PGTABLE_PROT_W);
 	read_unlock(&kvm->mmu_lock);
