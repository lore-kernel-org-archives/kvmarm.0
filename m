Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798272163;
	b=GcxAZZCF+b5r02KbC6aJLZQXwoRg4AxmlK2MA3AimfcqUaE9X8dBxvjFeJkAJu4WiEXp
	 7Dgpw6W3VyHnFIn/slixBA8eLm1U+sj4Rg9rh9QpayBdyPguT8vKWEH9SSX4K+ge86R3n
	 uAviJNF7y7LibX2ZaD/M95BcpmODpKkIkZkdlxyNzYjaOKJtsLbJl6fBX8OITYLaYI8ue
	 t9TnUFiyrGlDlunZ2nfI6BVKYHS5jb4v6GHwSJjpq+R+5H2pV6zPsHlC+RwJVeLDRS4Uz
	 LLWdRt1FbX/qiCZY8Iy1Df5wRPlVmO0BPtrwSjVbCtdGGD6cuYSmv0E3SjjiJ3uxGRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798272163;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=djvHdOhSLl0tfqbpVTCsIATVRw3qadJQ11p7KWx3BSg=;
	b=YCtch7HEs2Uk67QM+7BW2n03uhY4+lS0H+qD/JOEzt070FIdXCw6r2iB3dmB28ztThl6
	 nulcDQpqvVOWIrU8qlaTTKG2JCZsFeQCZ5HXptAtuephAul60aGyywZowXCPSS8+sswQt
	 lw/vAfR3A2mnKMTNP26DdkBTj2xo1nLH0kk4yfHiM1Rlhp72S0sLTDz/I8eAhShkQZzuZ
	 Oiw66tGCnubmv5Ob7yue1CZhlsv4BOopseomr4Yb/i0mODdy7AZv6zTESCwO7ibaqNJqP
	 G+Un8KLCookOYvepjdc2WUN9dAlXw1vh7quXESkJOkAUwglT8+Gaj8oq+lbjh9T2lHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=YPsbTvvF;
	arc=none smtp.remote-ip=113.46.200.226
Received: from canpmsgout11.his.huawei.com (canpmsgout11.his.huawei.com [113.46.200.226])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6091E60A3819
	for <kvmarm@lists.linux.dev>; Sat, 26 Dec 2026 08:02:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6091E60A3819
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=YPsbTvvF
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=djvHdOhSLl0tfqbpVTCsIATVRw3qadJQ11p7KWx3BSg=;
	b=YPsbTvvFMpt0li908lapXUUnFIxHU4oCriT5qfX9Nje9b/qrvq2OxYawYq80U7nhTp8kEhxpt
	M+XczRE6kAM1mvMyPwqybZf7juYupwpS03J216YB2J5uStosV/3GVgas7GBTi4Via8TltzuJ2CQ
	D1Jz4TC+a2AyjSGfnWXYEsw=
Received: from mail.maildlp.com (unknown [172.19.163.127])
	by canpmsgout11.his.huawei.com (SkyGuard) with ESMTPS id 4jxFQr2P6SzKm5D;
	Sat, 26 Dec 2026 16:00:52 +0800 (CST)
Received: from kwepemr100010.china.huawei.com (unknown [7.202.195.125])
	by mail.maildlp.com (Postfix) with ESMTPS id 390B940561;
	Sat, 26 Dec 2026 16:02:32 +0800 (CST)
Received: from huawei.com (10.50.163.32) by kwepemr100010.china.huawei.com
 (7.202.195.125) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Sat, 26 Dec
 2026 16:02:31 +0800
From: Tian Zheng <zhengtian10@huawei.com>
To: <pbonzini@redhat.com>, <corbet@lwn.net>, <catalin.marinas@arm.com>,
	<will@kernel.org>, <maz@kernel.org>, <oupton@kernel.org>,
	<zhengtian10@huawei.com>
CC: <seanjc@google.com>, <skhan@linuxfoundation.org>, <rdunlap@infradead.org>,
	<mark.rutland@arm.com>, <fuad.tabba@linux.dev>, <joey.gouly@arm.com>,
	<seiden@linux.ibm.com>, <suzuki.poulose@arm.com>, <yuzenghui@huawei.com>,
	<kvm@vger.kernel.org>, <linux-doc@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <kvmarm@lists.linux.dev>,
	<linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
	<linuxarm@huawei.com>, <wangzhou1@hisilicon.com>, <yangjinqian1@huawei.com>,
	<caijian18@h-partners.com>, <chenxuebin4@huawei.com>,
	<tangchengchang@huawei.com>, <liuyonglong@huawei.com>,
	<yezhenyu2@huawei.com>, <yubihong@huawei.com>, <leo.bras@arm.com>
Subject: [PATCH v6 07/13] KVM: arm64: Flush the HDBSS buffer on VM exit
Date: Sat, 26 Dec 2026 16:02:17 +0800
Message-ID: <20261226080223.1666764-8-zhengtian10@huawei.com>
X-Mailer: git-send-email 2.33.0
In-Reply-To: <20261226080223.1666764-1-zhengtian10@huawei.com>
References: <20261226080223.1666764-1-zhengtian10@huawei.com>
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
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
 kwepemr100010.china.huawei.com (7.202.195.125)

From: Eillon <yezhenyu2@huawei.com>

HDBSS entries accumulate in the per-vCPU buffer while the guest runs
and must be drained into the dirty bitmap or dirty ring before
userspace can observe them.

Flush at a single point. kvm_arch_vcpu_ioctl_run() flushes the buffer
on every VM exit, before the exit reason is handled. Flushing in the
run loop keeps the dirty-ring feedback timely, as a flush that passes
the ring's soft limit makes the vCPU exit to userspace for the
harvest before re-entering the guest.

kvm_arch_sync_dirty_log() needs no extra synchronization, as kicking
the vCPUs out of guest mode forces the exit-path flush.

Signed-off-by: Eillon <yezhenyu2@huawei.com>
Signed-off-by: Tian Zheng <zhengtian10@huawei.com>
---
 arch/arm64/include/asm/kvm_dirty_bit.h |  5 +++
 arch/arm64/kvm/arm.c                   | 14 ++++++++
 arch/arm64/kvm/dirty_bit.c             | 49 ++++++++++++++++++++++++++
 3 files changed, 68 insertions(+)

diff --git a/arch/arm64/include/asm/kvm_dirty_bit.h b/arch/arm64/include/asm/kvm_dirty_bit.h
index 351f573d4a45..5d89cfe99986 100644
--- a/arch/arm64/include/asm/kvm_dirty_bit.h
+++ b/arch/arm64/include/asm/kvm_dirty_bit.h
@@ -15,11 +15,16 @@

 #define KVM_ARM_HDBSS_DEFAULT_SIZE  PAGE_SIZE

+#define HDBSS_ENTRY_VALID	BIT(0)
+#define HDBSS_ENTRY_IPA	GENMASK_ULL(55, 12)
+
 static inline bool kvm_hdbss_enabled(struct kvm *kvm)
 {
 	return READ_ONCE(kvm->arch.mmu.vtcr) & VTCR_EL2_HDBSS;
 }

+void kvm_flush_hdbss_buffer(struct kvm_vcpu *vcpu);
+
 int kvm_arm_vcpu_alloc_hdbss(struct kvm_vcpu *vcpu);
 void kvm_arm_vcpu_free_hdbss(struct kvm_vcpu *vcpu);
 void __load_hdbss(struct kvm_vcpu *vcpu);
diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
index 89818d327342..4c3579117127 100644
--- a/arch/arm64/kvm/arm.c
+++ b/arch/arm64/kvm/arm.c
@@ -1580,6 +1580,8 @@ int kvm_arch_vcpu_ioctl_run(struct kvm_vcpu *vcpu)

 		trace_kvm_exit(ret, kvm_vcpu_trap_get_class(vcpu), *vcpu_pc(vcpu));

+		kvm_flush_hdbss_buffer(vcpu);
+
 		/* Exit types that need handling before we can be preempted */
 		handle_exit_early(vcpu, ret);

@@ -2217,7 +2219,19 @@ long kvm_arch_vcpu_unlocked_ioctl(struct file *filp, unsigned int ioctl,

 void kvm_arch_sync_dirty_log(struct kvm *kvm, struct kvm_memory_slot *memslot)
 {
+	unsigned long i;
+	struct kvm_vcpu *vcpu;
+
+	if (!kvm_hdbss_enabled(kvm))
+		return;

+	/*
+	 * The buffer is drained on every VM exit, so kicking running
+	 * vCPUs is enough to flush them; the dirty-log GET/CLEAR
+	 * protocol tolerates bits set concurrently with the snapshot.
+	 */
+	kvm_for_each_vcpu(i, vcpu, kvm)
+		kvm_vcpu_kick(vcpu);
 }

 static int kvm_vm_ioctl_set_device_addr(struct kvm *kvm,
diff --git a/arch/arm64/kvm/dirty_bit.c b/arch/arm64/kvm/dirty_bit.c
index 39029ae89e7c..75dc9dfe6718 100644
--- a/arch/arm64/kvm/dirty_bit.c
+++ b/arch/arm64/kvm/dirty_bit.c
@@ -62,3 +62,52 @@ void kvm_arm_vcpu_free_hdbss(struct kvm_vcpu *vcpu)
 	__free_pages(pg, order);
 }

+void kvm_flush_hdbss_buffer(struct kvm_vcpu *vcpu)
+{
+	int idx, curr_idx;
+	u64 prod;
+	u64 *hdbss_buf;
+	struct page *pg;
+	struct kvm *kvm = vcpu->kvm;
+	int srcu_idx;
+
+	/*
+	 * Gate on the hardware state, not the shared VTCR. A concurrent
+	 * mode-disable can clear the VTCR field while the hardware is
+	 * still recording, and a flush gated on the mode would skip
+	 * those entries.
+	 */
+	if (!system_supports_hdbss())
+		return;
+
+	pg = READ_ONCE(vcpu->arch.hdbss.hdbss_pg);
+	if (!pg)
+		return;
+
+	prod = read_sysreg_s(SYS_HDBSSPROD_EL2);
+	curr_idx = HDBSSPROD_IDX(prod);
+
+	if (curr_idx == 0)
+		return;
+
+	hdbss_buf = page_address(pg);
+
+	/* kvm_vcpu_mark_page_dirty() resolves the memslot under SRCU. */
+	srcu_idx = srcu_read_lock(&kvm->srcu);
+	for (idx = 0; idx < curr_idx; idx++) {
+		u64 gpa;
+
+		gpa = hdbss_buf[idx];
+		if (!(gpa & HDBSS_ENTRY_VALID))
+			continue;
+
+		gpa &= HDBSS_ENTRY_IPA;
+		kvm_vcpu_mark_page_dirty(vcpu, gpa >> PAGE_SHIFT);
+	}
+	srcu_read_unlock(&kvm->srcu, srcu_idx);
+
+	prod &= ~HDBSSPROD_EL2_INDEX_MASK;
+	write_sysreg_s(prod, SYS_HDBSSPROD_EL2);
+	vcpu->arch.hdbss.hdbssprod_el2 = prod;
+	isb();
+}
--
2.33.0

