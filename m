Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437924;
	b=0on4euX8rKGPaAiELQGX/VmOHuI6CGliEzMs3F+oS+uJvylCeasnBCFL7hWKcdUSLPyh
	 yQ+h2o9Cqyl63sUNQQFedChJX8oyYBC6lmv9oK5GsFN3gg/QdTPz3cfa4e4nws0DgffPV
	 u/vXA5M3gl1U2cIEWeWVh2RB/GCra/pB3uIDaoDOQzSe/usL8VDLAGuHwXJH86mb2ko1F
	 ODrMDgh6ewSmoCezpGNVLEo0PC1T87AkYoxuXlT/th6akNnUh13es2uLM9aKBoS2ntMML
	 xIfxpZ0YqjMOhc8UxJSFlTRQutGjKjvHWTBE+Qt63beoP1ocHxnTAxudshzkDBDcV6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437924;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZpB34wNvhnKkWj6sJswt6VZnflaHn7SUwveEjjzyj44=;
	b=PltLmPmOZw4Eax/nkSGqZ1H/dznnhTurnpOobD/UsvFAtSrwAO10AA7pT0mTtcMwUsGK
	 70DEhWxoBYM9aCX7iUFYzOCzFTlOQ+GZJJtRD5VpALJwnZs3KOZ0ceaqbnKNm0fprEX0m
	 pKr7V6ka9NztE5ljKtg0KJVTb5HpZntIO1WiVbs3ZbedmKX+Q+X6vqq1TU0+GKvpFJ7z4
	 zstd9Naq+HqU4v3QNkXag/EfzBnmMgI8fU8+TAgy/hg7PCRvlUvI9KrC5kGDRSrNIDA0A
	 s5gwviaW4NDEpEg8yNOeD6lHI4kusnB4E354bU2G7m1MIobRaaM+bTE4t0XFbhy2u1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=ncYXDzwK;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5DF23606A326;
	Wed, 16 Dec 2026 16:18:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DF23606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=ncYXDzwK
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 2E936143D;
	Wed, 16 Dec 2026 08:18:41 -0800 (PST)
Received: from e122027.arm.com (unknown [10.57.33.226])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id DFE3F3F628;
	Wed, 16 Dec 2026 08:18:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797437923; bh=HHeGpu2Ahit113Q7iZVBvdg+Fki3TEZC5BDLQcCS/V4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=ncYXDzwK/pYfS3gW9yGMZMviddVos1sJ3f/8C+ldWJRx1L8Ptn6KPZagbZqGONsL6
	 z1TMC7gNuzqeeqU8i3MTkPW1N2Lss8TjbDVTJvvZv7QSZU9mJQxHIg1UU4kxkelO+v
	 sCN+TLaxVf2W8XMXSjahwWmMbwRTDZHclU66WjIc=
From: Steven Price <steven.price@arm.com>
To: kvm@vger.kernel.org,
	kvmarm@lists.linux.dev
Cc: Suzuki K Poulose <suzuki.poulose@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Marc Zyngier <maz@kernel.org>,
	Will Deacon <will@kernel.org>,
	James Morse <james.morse@arm.com>,
	Oliver Upton <oliver.upton@linux.dev>,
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
	Steven Price <steven.price@arm.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Subject: [PATCH v8 08/12] KVM: arm64: CCA: Restrict Realm memslots to the lower IPA half
Date: Wed, 16 Dec 2026 16:17:42 +0000
Message-ID: <20261216161749.161009-9-steven.price@arm.com>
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

From: Suzuki K Poulose <suzuki.poulose@arm.com>

The upper half of a Realm's IPA space aliases its lower, protected half.
Restrict memslots to the lower half so a memslot cannot be created in
the shared alias.

Keep the existing post-creation move/delete restriction scoped to pKVM.
Protected VMs, including Realms, continue to reject dirty logging and
read-only memslots.

Signed-off-by: Suzuki K Poulose <suzuki.poulose@arm.com>
Signed-off-by: Steven Price <steven.price@arm.com>
Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>
Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Reviewed-by: Kohei Enju <enju.kohei@fujitsu.com>

---
Changes since v4:
- Remove the Realm guest_memfd memslot change restriction; private
  Realm faults now validate guest_memfd backing and attributes.
- Split out private-memory support and drop the unused early
  memslot validation hook.

Changes since v3:
- Explain the arm64-wide in-place conversion effect and keep the
  general IPA limit comment.

Changes since v1:
- Preserve private mappings if KVM invalidates a Realm guest_memfd
  slot before the prepare hook rejects its deletion.
---
 arch/arm64/kvm/mmu.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
index d1f5876fd071..ddb1874f3a51 100644
--- a/arch/arm64/kvm/mmu.c
+++ b/arch/arm64/kvm/mmu.c
@@ -2864,11 +2864,13 @@ int kvm_arch_prepare_memory_region(struct kvm *kvm,
 				   enum kvm_mr_change change)
 {
 	hva_t hva, reg_end;
+	gfn_t gfn_limit;
 	int ret = 0;
 
 	if (kvm_vm_is_protected(kvm)) {
 		/* Cannot modify memslots once a pVM has run. */
-		if (pkvm_hyp_vm_is_created(kvm) &&
+		if (kvm->arch.vm_flavor == VM_PROTECTED_PKVM &&
+		    pkvm_hyp_vm_is_created(kvm) &&
 		    (change == KVM_MR_DELETE || change == KVM_MR_MOVE)) {
 			return -EPERM;
 		}
@@ -2885,9 +2887,14 @@ int kvm_arch_prepare_memory_region(struct kvm *kvm,
 
 	/*
 	 * Prevent userspace from creating a memory region outside of the IPA
-	 * space addressable by the KVM guest IPA space.
+	 * space addressable by the KVM guest IPA space. Realm shared IPAs alias
+	 * the corresponding private IPAs, so Realm memslots must reside entirely
+	 * in the lower half of that space.
 	 */
-	if ((new->base_gfn + new->npages) > (kvm_phys_size(&kvm->arch.mmu) >> PAGE_SHIFT))
+	gfn_limit = kvm_phys_size(&kvm->arch.mmu) >> PAGE_SHIFT;
+	if (kvm_vm_is_realm(kvm))
+		gfn_limit >>= 1;
+	if (new->base_gfn + new->npages > gfn_limit)
 		return -EFAULT;
 
 	/*
-- 
2.43.0

