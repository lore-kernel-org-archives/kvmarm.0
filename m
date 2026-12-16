Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437939;
	b=NVhM4p1Uf1sXBotcCcQw1FYFEmtj1YTeXsWF1UaK9cpwRrkcSBz05u9pejHBpo5zbx6c
	 zRtF4M0HI08MEqbCbDAilcFdN/MIXrd4hbxn1ktU17q4DNHQaWw77flS3jKgoj0jHwDVU
	 RImCAmbCokjc+BaX2LqTw0noEPu56JPpvsxy2dLYfGdusyp6J+kuPMSX6eLQkt99BlNgN
	 uDcyVVgetraeQF3ZCJjlJ/Es/f0EzkL+XBfNvKiDSzbwHkWrRxjrxBtga2D+oQ2UWqDF2
	 7T/3JrbLMrwVVCW0VxBqvYv7UBFisTOiPbWW3LTUZo8Gbcu7p+4F2+rn5X3dpSuH34w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437939;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lygEGAb0axmrHkXHhOPQgwnHBB6Ohcr+LEV4Chq8vVA=;
	b=LdEeV1MkPEtX9jfMwSE1jYV2vZcwuzUAjN4ZOj4f684EMMQCTBxl0V6KDnkqME4Rrf+v
	 UZHiFnkJIQ9PhqQ/AGNSRu10fhSSncPW44drMwtNhqIxF+6ywyegLez8K5dUr+ik6gav7
	 t1dt6aEYslRJKYyivQ+SD3NXsbZ+I0TOZtxwe4b66qKua4YcN9hj75cIzIhepOgA3Cg52
	 +4nIuaUWtqJp/90JMhsRdh+dpYZu81V/7DfdNkj5IVlQ/VhiEmEWaY6ZbgjIKzL9ppQvK
	 VGIX+e0KDoNAS3Ic6/sbbiGAsRgNZU/cd48ZeC9ywarBK/1qo6btLqwGjRDbCOiLXng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=nOCnwg6T;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E1255606A326;
	Wed, 16 Dec 2026 16:18:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1255606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=nOCnwg6T
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id BCCD4169C;
	Wed, 16 Dec 2026 08:18:54 -0800 (PST)
Received: from e122027.arm.com (unknown [10.57.33.226])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 0BAA13F628;
	Wed, 16 Dec 2026 08:18:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797437937; bh=/Dvgz484IphOl2Inu0m7zwOYqJ56XTjTKTZhz5kArS8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=nOCnwg6Tg81YWXrDpabLd/1IpyFNEHjhLMbljMnz3UhnWI4dnnhgkPlt5sQ7wZ4Wn
	 imFDd9d6GulGVCB7sF6lb2A+u08pHtrwYi6mPjg6jYZJw3CChlM4lPaDFwaXSyKM+m
	 e+uRGo/fHOynrhpxsF70VDzQTLlc84sPV4EscDpQ=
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
	Kohei Enju <enju.kohei@fujitsu.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Subject: [PATCH v8 11/12] KVM: arm64: CCA: Support runtime faulting of memory
Date: Wed, 16 Dec 2026 16:17:45 +0000
Message-ID: <20261216161749.161009-12-steven.price@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216161749.161009-1-steven.price@arm.com>
References: <20261216161749.161009-1-steven.price@arm.com>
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

At runtime, if the realm guest accesses an IPA without a stage-2
mapping, then KVM fixes up the stage-2 mapping for the backing memory.

For memory in the lower (protected) region of IPA, verify that the
corresponding guest_memfd page is private before delegating to the RMM.
The RMM then maps the delegated page into the Realm. If the page is
already delegated, attempt to map it because another vCPU may not have
completed the mapping.

For memory in the upper (shared) IPA region, map the backing page as
non-secure memory. Check that a guest_memfd page is shared when the
fault uses guest_memfd; ordinary userspace-backed memslots can only be
mapped at unprotected IPAs and follow the normal user memory fault path.

If the fault IPA and guest_memfd attributes disagree then exit to
userspace with KVM_EXIT_MEMORY_FAULT so the VMM can perform the required
conversion. If a shared IPA has no memslot, KVM follows the existing
MMIO or abort-injection path. The latter can result in injecting a SEA
to the guest.

Co-developed-by: Suzuki K Poulose <suzuki.poulose@arm.com>
Signed-off-by: Suzuki K Poulose <suzuki.poulose@arm.com>
Signed-off-by: Steven Price <steven.price@arm.com>
Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

---
Changes since v7:
- Limit error cleanup to granules that delegation actually reached
  and assert that the stage-2 write lock is held.

Changes since v6:
- Attempt to map an already delegated page instead of assuming a
  racing vCPU installed its mapping. Pin the remaining pages when
  failed undelegation leaves progress unknown.

Changes since v5:
- Move protected VM fault lock, cache and pre-fault policy changes
  into a preceding VM flavour patch.

Changes since v4:
- Preserve completed RMI mappings on partial failure or interruption and
  report how far mapping progressed. Account for partial writable mappings
  when releasing the backing folio.
- Use the VM flavor to select the fault lock and pre-fault policy.

Changes since v3:
- Split Realm faults into dedicated guest_memfd and userspace
  mapping paths, leaving the native fault paths unchanged.
- Clarify that runtime RMI data mapping does not guarantee zeroed
  contents.

Changes since v2:
- Route all guest_memfd faults through gmem_abort(). Bound each
  protected RMI map call to its encoded range, create the required
  RTT levels, and tighten retry and error handling.

Changes since v1:
- Use the write side of mmu_lock and top up the MMU cache for Realm
  faults that may create RTTs. Skip unnecessary cache flushing,
  disable Realm pre-faulting, and tighten memory-fault and mapping
  retry handling.
---
 arch/arm64/include/asm/kvm_emulate.h |  13 ++
 arch/arm64/include/asm/kvm_rmi.h     |   8 +
 arch/arm64/kvm/mmu.c                 | 172 ++++++++++++++--
 arch/arm64/kvm/rmi.c                 | 285 +++++++++++++++++++++++++++
 4 files changed, 464 insertions(+), 14 deletions(-)

diff --git a/arch/arm64/include/asm/kvm_emulate.h b/arch/arm64/include/asm/kvm_emulate.h
index 32021bdf2610..8a71fddfdb85 100644
--- a/arch/arm64/include/asm/kvm_emulate.h
+++ b/arch/arm64/include/asm/kvm_emulate.h
@@ -847,4 +847,17 @@ static inline bool kvm_realm_is_created(struct kvm *kvm)
 	return kvm_vm_is_realm(kvm) && kvm_realm_state(kvm) != REALM_STATE_NONE;
 }
 
+static inline gpa_t kvm_gpa_from_fault(struct kvm *kvm, phys_addr_t ipa)
+{
+	if (!kvm_vm_is_realm(kvm))
+		return ipa;
+
+	return ipa & ~BIT(kvm->arch.realm.ia_bits - 1);
+}
+
+static inline gfn_t kvm_gfn_from_fault(struct kvm *kvm, phys_addr_t ipa)
+{
+	return gpa_to_gfn(kvm_gpa_from_fault(kvm, ipa));
+}
+
 #endif /* __ARM64_KVM_EMULATE_H__ */
diff --git a/arch/arm64/include/asm/kvm_rmi.h b/arch/arm64/include/asm/kvm_rmi.h
index 878c806a5513..9cae2df1c7ca 100644
--- a/arch/arm64/include/asm/kvm_rmi.h
+++ b/arch/arm64/include/asm/kvm_rmi.h
@@ -6,6 +6,7 @@
 #ifndef __ASM_KVM_RMI_H
 #define __ASM_KVM_RMI_H
 
+#include <asm/kvm_pgtable.h>
 #include <linux/arm-smccc-rmi.h>
 #include <linux/kvm.h>
 
@@ -90,6 +91,13 @@ void kvm_realm_unmap_range_filter(struct kvm *kvm,
 				  bool may_block,
 				  enum kvm_gfn_range_filter attr_filter);
 
+/* mapped_top is the first IPA beyond the prefix installed by this call. */
+int realm_map_ipa(struct kvm *kvm, phys_addr_t ipa,
+		  kvm_pfn_t pfn, unsigned long map_size,
+		  enum kvm_pgtable_prot prot,
+		  struct kvm_mmu_memory_cache *memcache,
+		  phys_addr_t *mapped_top);
+
 static inline bool kvm_realm_is_private_address(struct realm *realm,
 						unsigned long addr)
 {
diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
index 6b716c284d73..6a8d3515704a 100644
--- a/arch/arm64/kvm/mmu.c
+++ b/arch/arm64/kvm/mmu.c
@@ -450,6 +450,10 @@ static void stage2_flush_vm(struct kvm *kvm)
 	struct kvm_memory_slot *memslot;
 	int idx, bkt;
 
+	/* The RMM requires FWB, so Realm stage-2 mappings need no cache flush. */
+	if (kvm_vm_is_realm(kvm))
+		return;
+
 	idx = srcu_read_lock(&kvm->srcu);
 	write_lock(&kvm->mmu_lock);
 
@@ -1224,6 +1228,10 @@ void stage2_unmap_vm(struct kvm *kvm)
 	struct kvm_memory_slot *memslot;
 	int idx, bkt;
 
+	/* For realms this is handled by the RMM so nothing to do here */
+	if (kvm_vm_is_realm(kvm))
+		return;
+
 	idx = srcu_read_lock(&kvm->srcu);
 	mmap_read_lock(current->mm);
 	write_lock(&kvm->mmu_lock);
@@ -1889,6 +1897,64 @@ static int gmem_abort(const struct kvm_s2_fault_desc *s2fd,
 	return ret;
 }
 
+static int realm_gmem_abort(const struct kvm_s2_fault_desc *s2fd)
+{
+	struct kvm *kvm = s2fd->vcpu->kvm;
+	bool write_fault = kvm_s2_fault_is_write(s2fd);
+	bool exec_fault = kvm_s2_fault_is_exec(s2fd);
+	bool is_private;
+	enum kvm_pgtable_prot prot = KVM_PGTABLE_PROT_R | KVM_PGTABLE_PROT_W;
+	phys_addr_t mapped_top;
+	kvm_pfn_t pfn;
+	gfn_t gfn;
+	u64 mmu_seq;
+	void *memcache;
+	int ret;
+
+	memcache = get_mmu_memcache(s2fd->vcpu);
+	ret = topup_mmu_memcache(s2fd->mmu, memcache);
+	if (ret)
+		return ret;
+
+	gfn = kvm_gfn_from_fault(kvm, s2fd->fault_ipa);
+	is_private = kvm_realm_is_private_address(&kvm->arch.realm,
+						  s2fd->fault_ipa);
+	VM_WARN_ON_ONCE(write_fault && exec_fault);
+	VM_WARN_ON_ONCE(is_private && kvm_s2_fault_is_perm(s2fd));
+
+	mmu_seq = kvm->mmu_invalidate_seq;
+	/* Pairs with the smp_wmb() in kvm_mmu_invalidate_end(). */
+	smp_rmb();
+
+	if (is_private != kvm_gmem_is_private_gfn(kvm, gfn)) {
+		kvm_prepare_memory_fault_exit(s2fd->vcpu, gfn_to_gpa(gfn),
+					      PAGE_SIZE, write_fault, exec_fault,
+					      is_private);
+		return -EFAULT;
+	}
+
+	ret = kvm_gmem_get_pfn(kvm, s2fd->memslot, gfn, &pfn, NULL);
+	if (ret) {
+		kvm_prepare_memory_fault_exit(s2fd->vcpu, gfn_to_gpa(gfn),
+					      PAGE_SIZE, write_fault, exec_fault,
+					      is_private);
+		return ret;
+	}
+
+	kvm_fault_lock(kvm);
+	if (mmu_invalidate_retry(kvm, mmu_seq)) {
+		ret = -EAGAIN;
+	} else {
+		ret = realm_map_ipa(kvm, s2fd->fault_ipa, pfn, PAGE_SIZE,
+				    prot, memcache, &mapped_top);
+		if (mapped_top > s2fd->fault_ipa)
+			ret = 0;
+	}
+	kvm_fault_unlock(kvm);
+
+	return ret == -EAGAIN ? 0 : ret;
+}
+
 static int protected_pkvm_mem_abort(const struct kvm_s2_fault_desc *s2fd)
 {
 	unsigned int flags = FOLL_HWPOISON | FOLL_LONGTERM | FOLL_WRITE;
@@ -2049,7 +2115,8 @@ static int kvm_s2_fault_get_vma_info(const struct kvm_s2_fault_desc *s2fd,
 	 * mapping size to ensure we find the right PFN and lay down the
 	 * mapping in the right place.
 	 */
-	s2vi->gfn = ALIGN_DOWN(s2fd->fault_ipa, s2vi->vma_pagesize) >> PAGE_SHIFT;
+	s2vi->gfn = kvm_gfn_from_fault(kvm, ALIGN_DOWN(s2fd->fault_ipa,
+						       s2vi->vma_pagesize));
 
 	s2vi->mte_allowed = kvm_vma_mte_allowed(vma);
 
@@ -2296,8 +2363,66 @@ static int kvm_s2_fault_map(const struct kvm_s2_fault_desc *s2fd,
 	return ret;
 }
 
+static int realm_s2_fault_map(const struct kvm_s2_fault_desc *s2fd,
+			      const struct kvm_s2_fault_vma_info *s2vi,
+			      enum kvm_pgtable_prot prot,
+			      void *memcache,
+			      struct kvm_s2_fault_result *result)
+{
+	struct kvm *kvm = s2fd->vcpu->kvm;
+	bool writable = prot & KVM_PGTABLE_PROT_W;
+	phys_addr_t mapped_top = 0, map_start = 0;
+	long mapping_size = s2vi->vma_pagesize;
+	kvm_pfn_t pfn = s2vi->pfn;
+	gfn_t gfn = s2vi->gfn;
+	int ret = -EAGAIN;
+
+	kvm_fault_lock(kvm);
+	if (mmu_invalidate_retry(kvm, s2vi->mmu_seq))
+		goto out_unlock;
+
+	if (mapping_size == PAGE_SIZE && s2vi->max_map_size != PAGE_SIZE) {
+		mapping_size = transparent_hugepage_adjust(s2fd, &pfn, &gfn);
+		if (mapping_size < 0) {
+			ret = mapping_size;
+			goto out_unlock;
+		}
+	}
+
+	map_start = ALIGN_DOWN(s2fd->fault_ipa, mapping_size);
+	ret = realm_map_ipa(kvm, s2fd->fault_ipa, pfn, mapping_size,
+			    prot, memcache, &mapped_top);
+	if (mapped_top > s2fd->fault_ipa)
+		ret = 0;
+
+out_unlock:
+	/* A partial writable mapping still requires the backing folio to be dirty. */
+	kvm_release_faultin_page(kvm, s2vi->page, mapped_top <= map_start,
+				 writable);
+	kvm_fault_unlock(kvm);
+
+	if (ret == -EAGAIN)
+		return result ? ret : 0;
+
+	if (result && !ret) {
+		if (mapped_top == map_start + mapping_size)
+			result->mapping_size = mapping_size;
+		else
+			result->mapping_size = PAGE_SIZE;
+	}
+
+	return ret;
+}
+
+typedef int (*kvm_s2_fault_map_fn)(const struct kvm_s2_fault_desc *s2fd,
+				   const struct kvm_s2_fault_vma_info *s2vi,
+				   enum kvm_pgtable_prot prot,
+				   void *memcache,
+				   struct kvm_s2_fault_result *result);
+
 static int user_mem_abort(const struct kvm_s2_fault_desc *s2fd,
-			  struct kvm_s2_fault_result *result)
+			  struct kvm_s2_fault_result *result,
+			  kvm_s2_fault_map_fn fault_map)
 {
 	bool perm_fault = kvm_s2_fault_is_perm(s2fd);
 	struct kvm_s2_fault_vma_info s2vi = {};
@@ -2306,13 +2431,14 @@ static int user_mem_abort(const struct kvm_s2_fault_desc *s2fd,
 	int ret;
 
 	/*
-	 * Permission faults just need to update the existing leaf entry,
-	 * and so normally don't require allocations from the memcache. The
-	 * only exception to this is when dirty logging is enabled at runtime
-	 * and a fault needs to collapse a block entry into a table.
-	 * Under pKVM a permission fault can also collapse pages into a block,
-	 * which needs a fresh mapping object, and the hypervisor requires the
-	 * min-pages memcache even when the install allocates nothing.
+	 * Permission faults normally only update an existing leaf entry, so
+	 * they do not require allocations from the memcache. The exceptions are:
+	 * - Dirty logging can be enabled at runtime, requiring a block entry
+	 *   to be collapsed into a table.
+	 * - Realms can require new RTT levels when replacing a mapping.
+	 * - Under pKVM, a permission fault can collapse pages into a block,
+	 *   requiring a fresh mapping object. The hypervisor also requires the
+	 *   min-pages memcache even when the install allocates nothing.
 	 */
 	memcache = get_mmu_memcache(s2fd->vcpu);
 	if (!perm_fault || memslot_is_logging(s2fd->memslot) ||
@@ -2339,7 +2465,7 @@ static int user_mem_abort(const struct kvm_s2_fault_desc *s2fd,
 		return ret;
 	}
 
-	return kvm_s2_fault_map(s2fd, &s2vi, prot, memcache, result);
+	return fault_map(s2fd, &s2vi, prot, memcache, result);
 }
 
 static int kvm_vm_mem_abort(const struct kvm_s2_fault_desc *s2fd)
@@ -2351,7 +2477,25 @@ static int kvm_vm_mem_abort(const struct kvm_s2_fault_desc *s2fd)
 	if (kvm_slot_has_gmem(s2fd->memslot))
 		return gmem_abort(s2fd, NULL);
 	else
-		return user_mem_abort(s2fd, NULL);
+		return user_mem_abort(s2fd, NULL, kvm_s2_fault_map);
+}
+
+static int __maybe_unused realm_mem_abort(const struct kvm_s2_fault_desc *s2fd)
+{
+	struct kvm *kvm = s2fd->vcpu->kvm;
+
+	VM_WARN_ON_ONCE(kvm_s2_fault_is_perm(s2fd) &&
+			!esr_abt_is_write_fault(s2fd->esr) &&
+			!kvm_s2_fault_is_exec(s2fd));
+
+	if (kvm_realm_is_private_address(&kvm->arch.realm, s2fd->fault_ipa) &&
+	    !kvm_slot_has_gmem(s2fd->memslot))
+		return -EINVAL;
+
+	if (kvm_slot_has_gmem(s2fd->memslot))
+		return realm_gmem_abort(s2fd);
+	else
+		return user_mem_abort(s2fd, NULL, realm_s2_fault_map);
 }
 
 /* Resolve the access fault by making the page young again. */
@@ -2556,7 +2700,7 @@ int kvm_handle_guest_abort(struct kvm_vcpu *vcpu)
 		nested = &nested_trans;
 	}
 
-	gfn = ipa >> PAGE_SHIFT;
+	gfn = kvm_gfn_from_fault(kvm, ipa);
 	memslot = gfn_to_memslot(kvm, gfn);
 	hva = gfn_to_hva_memslot_prot(memslot, gfn, &writable);
 	write_fault = esr_abt_is_write_fault(esr);
@@ -2600,7 +2744,7 @@ int kvm_handle_guest_abort(struct kvm_vcpu *vcpu)
 		 * of the page size.
 		 */
 		ipa |= FAR_TO_FIPA_OFFSET(kvm_vcpu_get_hfar(vcpu));
-		ret = io_mem_abort(vcpu, ipa);
+		ret = io_mem_abort(vcpu, kvm_gpa_from_fault(kvm, ipa));
 		goto out_unlock;
 	}
 
@@ -3104,7 +3248,7 @@ static long __pre_fault_s2(struct kvm_s2_mmu *mmu, struct kvm_vcpu *vcpu,
 	if (is_gmem)
 		ret = gmem_abort(&s2fd, &result);
 	else
-		ret = user_mem_abort(&s2fd, &result);
+		ret = user_mem_abort(&s2fd, &result, kvm_s2_fault_map);
 	if (IS_ERR_VALUE(ret))
 		return ret;
 	return result.mapping_size;
diff --git a/arch/arm64/kvm/rmi.c b/arch/arm64/kvm/rmi.c
index dd518aed5cd0..42fef721d3a9 100644
--- a/arch/arm64/kvm/rmi.c
+++ b/arch/arm64/kvm/rmi.c
@@ -480,6 +480,291 @@ void kvm_realm_unmap_range_filter(struct kvm *kvm, unsigned long start,
 	}
 }
 
+static unsigned long addr_range_desc(struct realm *realm,
+				     unsigned long ipa, unsigned long phys,
+				     unsigned long size, unsigned long state)
+{
+	unsigned long count = 1;
+	unsigned long out;
+	int rmi_size;
+
+	for (rmi_size = KVM_PGTABLE_LAST_LEVEL - realm->start_level;
+	     rmi_size >= 0; rmi_size--) {
+		unsigned long entry_size = rmi_addr_block_size_to_bytes(rmi_size);
+
+		if (size >= entry_size && IS_ALIGNED(ipa, entry_size) &&
+		    IS_ALIGNED(phys, entry_size))
+			break;
+	}
+
+	if (rmi_size == 0) {
+		/*
+		 * Stop at the next block boundary so that a later iteration can
+		 * use a larger mapping when both addresses are aligned.
+		 */
+		count = MIN(size >> PAGE_SHIFT, PTRS_PER_PTE - 1);
+		count = min(count, (PMD_SIZE - (ipa & (PMD_SIZE - 1))) >> PAGE_SHIFT);
+		count = min(count, (PMD_SIZE - (phys & (PMD_SIZE - 1))) >> PAGE_SHIFT);
+	}
+
+	WARN_ON(phys & ~PAGE_MASK);
+
+	out = FIELD_PREP(RMI_ADDR_RANGE_BLOCK_SIZE_MASK, rmi_size) |
+	      FIELD_PREP(RMI_ADDR_RANGE_COUNT_MASK, count) |
+	      FIELD_PREP(RMI_ADDR_RANGE_STATE_MASK, state);
+	out |= phys & PAGE_MASK;
+
+	return out;
+}
+
+static unsigned long addr_range_desc_size(unsigned long range_desc)
+{
+	return RMI_ADDR_RANGE_COUNT(range_desc) *
+		rmi_addr_block_size_to_bytes(RMI_ADDR_RANGE_BLOCK_SIZE(range_desc));
+}
+
+/* Allow one retry per RTT level, plus two for replacement or a race. */
+#define REALM_MAP_MAX_RETRIES	(KVM_PGTABLE_LAST_LEVEL + 2)
+
+static int realm_map_protected(struct kvm *kvm,
+			       unsigned long ipa,
+			       kvm_pfn_t pfn,
+			       unsigned long map_size,
+			       struct kvm_mmu_memory_cache *memcache,
+			       phys_addr_t *mapped_top)
+{
+	struct realm *realm = &kvm->arch.realm;
+	phys_addr_t phys = __pfn_to_phys(pfn);
+	phys_addr_t rd = realm->rd_phys;
+	phys_addr_t delegated_phys;
+	unsigned long ipa_top;
+	unsigned int retries = 0;
+	long ret = 0;
+
+	lockdep_assert_held_write(&kvm->mmu_lock);
+
+	if (WARN_ON(!IS_ALIGNED(map_size, PAGE_SIZE) ||
+		    !IS_ALIGNED(ipa, map_size)))
+		return -EINVAL;
+
+	if (rmi_delegate_range(phys, map_size, &delegated_phys)) {
+		if (delegated_phys == phys) {
+			/*
+			 * Another vCPU likely raced to delegate and map the page, but
+			 * it may also be delegated without a mapping after an error.
+			 * Try to map the page rather than assume it is already mapped.
+			 */
+			map_size = PAGE_SIZE;
+		} else {
+			/* Partial delegation - map as much as we can */
+			map_size = delegated_phys - phys;
+		}
+	}
+
+	ipa_top = ipa + map_size;
+
+	while (ipa < ipa_top) {
+		unsigned long flags = RMI_ADDR_TYPE_SINGLE;
+		unsigned long range_desc = addr_range_desc(realm, ipa, phys,
+							   ipa_top - ipa,
+							   RMI_OP_MEM_DELEGATED);
+		unsigned long call_top = ipa + addr_range_desc_size(range_desc);
+		unsigned long out_top;
+
+		ret = rmi_rtt_data_map(rd, ipa, call_top, flags, range_desc,
+				       &out_top);
+		if (ret < 0)
+			goto err_undelegate;
+
+		if (RMI_RESULT_STATUS(ret) == RMI_ERROR_RTT) {
+			/* Create missing RTTs and retry */
+			int level = RMI_RESULT_DATA_LEVEL(ret);
+			int req_level = KVM_PGTABLE_LAST_LEVEL -
+				RMI_ADDR_RANGE_BLOCK_SIZE(range_desc);
+
+			if (++retries > REALM_MAP_MAX_RETRIES ||
+			    level < realm->start_level || level >= req_level) {
+				ret = -ENXIO;
+				goto err_undelegate;
+			}
+			ret = realm_create_rtt_levels(realm, ipa, level,
+						      req_level,
+						      memcache);
+			if (ret)
+				goto err_undelegate;
+
+			continue;
+		}
+
+		if (ret) {
+			ret = RMI_RESULT_STATUS(ret) == RMI_BLOCKED ? -EAGAIN : -ENXIO;
+			goto err_undelegate;
+		}
+
+		/* An IRQ can stop the RMM before it maps the first entry. */
+		if (out_top == ipa) {
+			ret = -EAGAIN;
+			goto err_undelegate;
+		}
+		if (WARN_ON_ONCE(out_top < ipa || out_top > call_top)) {
+			ret = -ENXIO;
+			goto err_undelegate;
+		}
+
+		phys += out_top - ipa;
+		ipa = out_top;
+		*mapped_top = ipa;
+		retries = 0;
+	}
+
+	return 0;
+
+err_undelegate:
+	/*
+	 * Only release unmapped granules covered by delegation progress.
+	 * mmu_lock excludes other mappings until cleanup completes. If a
+	 * previous fault already mapped the granule, delegation made no
+	 * progress and there is nothing to undelegate.
+	 */
+	if (phys < delegated_phys &&
+	    WARN_ON(rmi_undelegate_range(phys, delegated_phys - phys))) {
+		/* Progress is unknown, so pin the whole range. */
+		for (; phys < delegated_phys; phys += PAGE_SIZE)
+			get_page(phys_to_page(phys));
+	}
+	return ret < 0 ? ret : -ENXIO;
+}
+
+static int realm_map_unprotected(struct kvm *kvm,
+				 unsigned long ipa,
+				 kvm_pfn_t pfn,
+				 unsigned long size,
+				 enum kvm_pgtable_prot prot,
+				 struct kvm_mmu_memory_cache *memcache,
+				 phys_addr_t *mapped_top)
+{
+	struct realm *realm = &kvm->arch.realm;
+	unsigned long attr, flags = 0;
+	phys_addr_t rd = realm->rd_phys;
+	phys_addr_t phys = __pfn_to_phys(pfn);
+	unsigned long ipa_top = ipa + size;
+	unsigned int retries = 0;
+	long ret;
+
+	if (WARN_ON(!IS_ALIGNED(size, PAGE_SIZE)))
+		return -EINVAL;
+
+	switch (prot & (KVM_PGTABLE_PROT_DEVICE | KVM_PGTABLE_PROT_NORMAL_NC)) {
+	case KVM_PGTABLE_PROT_DEVICE | KVM_PGTABLE_PROT_NORMAL_NC:
+		return -EINVAL;
+	case KVM_PGTABLE_PROT_DEVICE:
+		attr = MT_S2_FWB_DEVICE_nGnRE;
+		break;
+	case KVM_PGTABLE_PROT_NORMAL_NC:
+		attr = MT_S2_FWB_NORMAL_NC;
+		break;
+	default:
+		attr = MT_S2_FWB_NORMAL;
+	}
+
+	flags |= FIELD_PREP(RMI_RTT_UNPROT_MAP_FLAGS_MEMATTR_MASK, attr);
+
+	/*
+	 * An instruction fetch from an unprotected IPA takes a Synchronous
+	 * External Abort in the Realm. KVM never handles an execute permission
+	 * fault for an unprotected mapping.
+	 */
+	if (prot & KVM_PGTABLE_PROT_R)
+		flags |= FIELD_PREP(RMI_RTT_UNPROT_MAP_FLAGS_S2AP_MASK, RMI_S2AP_DIRECT_READ);
+	if (prot & KVM_PGTABLE_PROT_W)
+		flags |= FIELD_PREP(RMI_RTT_UNPROT_MAP_FLAGS_S2AP_MASK, RMI_S2AP_DIRECT_WRITE);
+
+	/* TODO: Batch mappings with RMI_ADDR_TYPE_LIST. */
+	flags |= RMI_ADDR_TYPE_SINGLE;
+
+	while (ipa < ipa_top) {
+		unsigned long range_desc = addr_range_desc(realm, ipa, phys,
+							   ipa_top - ipa,
+							   RMI_OP_MEM_UNDELEGATED);
+		unsigned long call_top = ipa + addr_range_desc_size(range_desc);
+		unsigned long out_top;
+
+		ret = rmi_rtt_unprot_map(rd, ipa, call_top, flags, range_desc,
+					 &out_top);
+		if (ret < 0)
+			return ret;
+
+		if (ret) {
+			/* Create missing RTTs and retry */
+			int level = RMI_RESULT_DATA_LEVEL(ret);
+			int req_level = KVM_PGTABLE_LAST_LEVEL -
+				RMI_ADDR_RANGE_BLOCK_SIZE(range_desc);
+
+			if (RMI_RESULT_STATUS(ret) == RMI_BLOCKED)
+				return -EAGAIN;
+			if (RMI_RESULT_STATUS(ret) != RMI_ERROR_RTT ||
+			    ++retries > REALM_MAP_MAX_RETRIES ||
+			    level < realm->start_level)
+				return -ENXIO;
+
+			/* Replace an existing mapping to update its permissions. */
+			if (level >= req_level) {
+				realm_unmap_shared_range(kvm, ipa, ipa_top, false,
+							 memcache);
+				continue;
+			}
+
+			ret = realm_create_rtt_levels(realm, ipa, level,
+						      req_level,
+						      memcache);
+			if (ret)
+				return ret;
+
+			continue;
+		}
+
+		/* Retry the fault after releasing mmu_lock to service the IRQ. */
+		if (out_top == ipa)
+			return -EAGAIN;
+		if (WARN_ON_ONCE(out_top < ipa || out_top > call_top))
+			return -ENXIO;
+
+		phys += out_top - ipa;
+		ipa = out_top;
+		*mapped_top = ipa;
+		retries = 0;
+	}
+
+	return 0;
+}
+
+int realm_map_ipa(struct kvm *kvm, phys_addr_t ipa,
+		  kvm_pfn_t pfn, unsigned long map_size,
+		  enum kvm_pgtable_prot prot,
+		  struct kvm_mmu_memory_cache *memcache,
+		  phys_addr_t *mapped_top)
+{
+	struct realm *realm = &kvm->arch.realm;
+
+	if (kvm_realm_state(kvm) != REALM_STATE_ACTIVE) {
+		*mapped_top = 0;
+		return -EBUSY;
+	}
+
+	ipa = ALIGN_DOWN(ipa, map_size);
+	*mapped_top = ipa;
+	if (!kvm_realm_is_private_address(realm, ipa)) {
+		return realm_map_unprotected(kvm, ipa, pfn, map_size, prot,
+					    memcache, mapped_top);
+	}
+
+	/* It's impossible to map protected pages read-only. */
+	if (WARN_ON(!(prot & KVM_PGTABLE_PROT_W)))
+		return -EFAULT;
+	return realm_map_protected(kvm, ipa, pfn, map_size, memcache,
+				   mapped_top);
+}
+
 void kvm_destroy_realm(struct kvm *kvm)
 {
 	struct realm *realm = &kvm->arch.realm;
-- 
2.43.0

