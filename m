Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385505;
	b=EF8AMPUyCUdghFXLGfp0DJDnW+UeYDfO2neE1/gdMUUDLvl04BvOJ/xJ8iyJQABv72wn
	 T4H3bFSXBcE0R1AalhTOhMP4zLkm//JqrePWH7hfESiSDgRqWvCDG8/96Yya5nvmFPd8J
	 uRH6GH49/VETZ1aPGuW0Le+ARs5OAc5/iZQ0kRh/brpdoRdM+L0wI2V0+KVkMc0wB/Kvd
	 o7IeXu5te5kQAZmPvxKo8f0mwde2A72ifnarVMgPTjyWQ06F13dLYioKfe11dwRFsxTxi
	 ZSqWDKQkLNx2ZzorTkYsL69EwGzcoZCACl4jdV1duPo2plTh2y/xlnbk/MrHFqq0ASg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385505;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=n0EcWnQbQYAzLpDRKPWeGj2scKjeYxLCUp9d04IEwdo=;
	b=lHG27fa1xLLy91riIaz8AyMDV1Qv/HYj0KzhQu9lM51O4RpDQPxAsfXR4wPXkbvGnEBG
	 4TPUUMC2sZ698Xf57C0zyeOGBwtoAmgjYNBtHzLoaUOxhK/YehDmmM1liOnBOFrtXtg3f
	 u7LYbeUzWSGAJOACrgaKOVyrbgacjdCTOnRZ5660nUO32hrnDkkDdecvp7vAxkvZPEDtz
	 kj+59x6GbS1aMEv/AsZciIf6A5/dPvyByoLPFz33Z7brBYhmWjTNcRlyT77lMqbxajt2b
	 4keOVd2Tp0HW87HPZxdE/p5bOSWttjqEgEzOqpP9QY2plV0GBSCvPZYvtajo6qKmsMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=O7tXoKYY;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6B307606A322;
	Fri,  4 Dec 2026 11:58:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B307606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=O7tXoKYY
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 0A1571684;
	Fri,  4 Dec 2026 03:58:22 -0800 (PST)
Received: from e122027.cambridge.arm.com (e122027.cambridge.arm.com [10.0.128.193])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 7CBC33F632;
	Fri,  4 Dec 2026 03:58:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796385504; bh=0DJQSoqQ2CpZBKGG97reZY+AusMsjOneqRF4jU3K4TY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=O7tXoKYYqlbP6XHzFO2z3RP2TOgw3UdCLgbKVnQNFlRvFz+5PLAvjOzJNg5Kk8WKf
	 DCulhQP4H/LfsTrndTis+3vBiJeSTm3gH3VAC+I4rWUj6WhIom4USOX5+9nkvcDuHv
	 U2+89iZXIyvRkreh7IvArTfWeHOI0lvJMTaiMrrE=
From: Steven Price <steven.price@arm.com>
To: kvm@vger.kernel.org,
	kvmarm@lists.linux.dev
Cc: Steven Price <steven.price@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Marc Zyngier <maz@kernel.org>,
	Will Deacon <will@kernel.org>,
	James Morse <james.morse@arm.com>,
	Oliver Upton <oliver.upton@linux.dev>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Joey Gouly <joey.gouly@arm.com>,
	Alexandru Elisei <alexandru.elisei@arm.com>,
	Christoffer Dall <christoffer.dall@arm.com>,
	Fuad Tabba <tabba@google.com>,
	linux-coco@lists.linux.dev,
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>,
	Gavin Shan <gshan@redhat.com>,
	Shanker Donthineni <sdonthineni@nvidia.com>,
	Alper Gun <alpergun@google.com>,
	"Aneesh Kumar K . V" <aneesh.kumar@kernel.org>,
	Emi Kisanuki <fj0570is@fujitsu.com>,
	Vishal Annapurve <vannapurve@google.com>,
	WeiLin.Chang@arm.com,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Kohei Enju <enju.kohei@fujitsu.com>
Subject: [PATCH v6 09/11] KVM: arm64: Select protected VM behaviour by VM flavour
Date: Fri,  4 Dec 2026 11:57:16 +0000
Message-ID: <20261204115725.45272-10-steven.price@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204115725.45272-1-steven.price@arm.com>
References: <20261204115725.45272-1-steven.price@arm.com>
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

Use the VM flavour when choosing the stage-2 fault lock, fault memory
cache, pre-fault policy and ptdump visibility. This prepares these paths
for Realm VMs, whose stage-2 tables are managed outside the host.

Move the VM flavour helper outside the nVHE guard so the shared
fault-lock helpers can use it.

Signed-off-by: Steven Price <steven.price@arm.com>

---
Changes since v5:
- New patch: select the fault lock, cache, pre-fault policy and
  stage-2 debugfs visibility by VM flavour.
---
 arch/arm64/include/asm/kvm_host.h | 4 ++--
 arch/arm64/include/asm/kvm_mmu.h  | 4 ++--
 arch/arm64/kvm/mmu.c              | 4 ++--
 arch/arm64/kvm/ptdump.c           | 4 ++--
 4 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/arch/arm64/include/asm/kvm_host.h b/arch/arm64/include/asm/kvm_host.h
index 55673d08e3eb..505c0c5b7dbb 100644
--- a/arch/arm64/include/asm/kvm_host.h
+++ b/arch/arm64/include/asm/kvm_host.h
@@ -1601,12 +1601,12 @@ struct kvm *kvm_arch_alloc_vm(void);
 #define kvm_vm_is_protected(kvm)	((kvm)->arch.vm_flavor >= __VM_PROTECTED)
 #define vcpu_is_protected(vcpu)		kvm_vm_is_protected((vcpu)->kvm)
 
-#define kvm_vm_hyp_is_distrusting(kvm)	((kvm)->arch.vm_flavor >= __VM_DISTRUSTING_HYP)
-
 #endif	/* __KVM_NVHE_HYPERVISOR__ */
 
 #define kvm_vm_is_realm(kvm)		((kvm)->arch.vm_flavor == VM_REALM)
 
+#define kvm_vm_hyp_is_distrusting(kvm)	((kvm)->arch.vm_flavor >= __VM_DISTRUSTING_HYP)
+
 #define kvm_arch_has_private_mem(kvm) kvm_vm_is_realm(kvm)
 
 #define kvm_has_mte(kvm)					\
diff --git a/arch/arm64/include/asm/kvm_mmu.h b/arch/arm64/include/asm/kvm_mmu.h
index 32392abf2e21..a70f8bd4b2b9 100644
--- a/arch/arm64/include/asm/kvm_mmu.h
+++ b/arch/arm64/include/asm/kvm_mmu.h
@@ -371,7 +371,7 @@ static inline bool kvm_is_nested_s2_mmu(struct kvm *kvm, struct kvm_s2_mmu *mmu)
 
 static inline void kvm_fault_lock(struct kvm *kvm)
 {
-	if (is_protected_kvm_enabled())
+	if (kvm_vm_hyp_is_distrusting(kvm))
 		write_lock(&kvm->mmu_lock);
 	else
 		read_lock(&kvm->mmu_lock);
@@ -379,7 +379,7 @@ static inline void kvm_fault_lock(struct kvm *kvm)
 
 static inline void kvm_fault_unlock(struct kvm *kvm)
 {
-	if (is_protected_kvm_enabled())
+	if (kvm_vm_hyp_is_distrusting(kvm))
 		write_unlock(&kvm->mmu_lock);
 	else
 		read_unlock(&kvm->mmu_lock);
diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
index ce7cea447f58..a1ae89ce3707 100644
--- a/arch/arm64/kvm/mmu.c
+++ b/arch/arm64/kvm/mmu.c
@@ -2317,7 +2317,7 @@ static int user_mem_abort(const struct kvm_s2_fault_desc *s2fd,
 	 */
 	memcache = get_mmu_memcache(s2fd->vcpu);
 	if (!perm_fault || memslot_is_logging(s2fd->memslot) ||
-	    is_protected_kvm_enabled()) {
+	    kvm_vm_hyp_is_distrusting(s2fd->vcpu->kvm)) {
 		ret = topup_mmu_memcache(s2fd->mmu, memcache);
 		if (ret)
 			return ret;
@@ -3136,7 +3136,7 @@ pre_fault_bytes_consumed(gpa_t gpa, unsigned long granule_size,
 
 int kvm_arch_pre_fault_allowed(struct kvm_vcpu *vcpu)
 {
-	if (is_protected_kvm_enabled())
+	if (kvm_vm_hyp_is_distrusting(vcpu->kvm))
 		return -EOPNOTSUPP;
 	if (!kvm_vcpu_initialized(vcpu))
 		return -ENOEXEC;
diff --git a/arch/arm64/kvm/ptdump.c b/arch/arm64/kvm/ptdump.c
index 9f0aebacea5b..ec3acbefa1be 100644
--- a/arch/arm64/kvm/ptdump.c
+++ b/arch/arm64/kvm/ptdump.c
@@ -321,8 +321,8 @@ void kvm_nested_s2_ptdump_create_debugfs(struct kvm_s2_mmu *mmu, int idx)
 
 void kvm_s2_ptdump_create_debugfs(struct kvm *kvm)
 {
-	/* pKVM handles the page-tables in the hypervisor */
-	if (is_protected_kvm_enabled())
+	/* Protected VMs have stage-2 tables outside the host's access. */
+	if (kvm_vm_hyp_is_distrusting(kvm))
 		return;
 
 	debugfs_create_file("stage2_page_tables", 0400, kvm->debugfs_dentry,
-- 
2.43.0

