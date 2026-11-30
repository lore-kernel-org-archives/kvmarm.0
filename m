Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796048756;
	b=unQGEHRiZpB7M9WBkGRJhlXB28nsl2I0svMo7rvpJu6O7NxTpS/SUuZXXr8CFEbBWj/I
	 xdONjisku9YTqwxkNe8fRi+FjZfvXnhwAMky8frcduW4yuizNwrPoLpmpTELtb5szD7KJ
	 pXchq+UldcgVMYE/BStt+sjBgHxwpRZ7YJMHDO7cTRsLpfDacmftUXpam8/XIYZ+iJDWs
	 1qcGB1A1/ApUAc1GG+g244tLpR5IfRcSiaykeE5PF8AvqcKd/15rG2tGC1MNoh+z/Ey0a
	 2XLJCjLCTAcqY/iQUXU+1989H/gzQxfTwaf7FZQhrHI0DcR+YAouVn1jx8af8j5SIUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048756;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=itEt2+enuA61rTVezm8Ipt7FQlKdHA7QzwuyAetvBWM=;
	b=tJbROYsbDPLOLqBDdYjricl6Q01yFGGg7yAGvkWYwnSXT2WVp3hBTRtFKDkqChSHadGc
	 ePNLOnZmKbqmKPmc4Brnm0onUslHrskn2fBwBwhIAvl6MDV08ka2Z2Aoowsvsh3/A+XMP
	 xpdDeBNhq9QNANWrd7olWnnJLYnWn+LTtU/6m9weZcD6PYaHIA4Org/mENRhOA66m6fDl
	 241BLGmoogDI5FVOoDTx34DjZdSqsvp+7QDeva/C/r71+tuvMaSLKh/wNXopckDTekQ1B
	 pzS8aFwf11d66f+sLH+A7EBXi/+sR16AC/dKHLMt3tGLjPP7IeQYAZn6WEyqF4l8k1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=vk5K41na;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EE9A7606A32C;
	Mon, 30 Nov 2026 14:25:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE9A7606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=vk5K41na
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 7EB451650;
	Mon, 30 Nov 2026 06:25:52 -0800 (PST)
Received: from e122027.arm.com (unknown [10.57.63.145])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id A57503F7D8;
	Mon, 30 Nov 2026 06:25:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796048755; bh=brK+22tLl+zKGJrFnL0cZr7+Ckej2cRNJgK7CFTtQT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=vk5K41naHNNCvHZin7xHTqt7WZKn74Na67JAIpzjB5wG7AiPId5Cpz1HT6p0gubTl
	 7FzXhLoBrmXABhdMre7vfxeU3W81ZExPo2qnBPZdOnQuCA2+5B0PMozp6wNujk+m1e
	 esoVLoL6fA7I5YM3Ddz6n9RG+Kf9WGg4o7VSj/Fc=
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
	Ackerley Tng <ackerleytng@google.com>
Subject: [PATCH v5 01/11] KVM: arm64: guest_memfd: Drop mmap requirement for memslots
Date: Mon, 30 Nov 2026 14:25:22 +0000
Message-ID: <20261130142534.219108-2-steven.price@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130142534.219108-1-steven.price@arm.com>
References: <20261130142534.219108-1-steven.price@arm.com>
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

Arm64 rejects guest_memfd-backed memslots unless generic KVM marks
them KVM_MEMSLOT_GMEM_ONLY. Without in-place conversion, that flag is
set for mmap-capable guest_memfd files, reflecting the original arm64
requirement for userspace-mappable backing.

Realm VMs also need to bind private-only guest_memfd files, which do
not support mmap. Their fault path obtains PFNs directly from
guest_memfd through kvm_gmem_get_pfn(), without a userspace mapping.
Remove the memslot restriction so these files can be used by Realms.
Userspace remains responsible for supplying backing for shared IPAs.

Suggested-by: Ackerley Tng <ackerleytng@google.com>
Fixes: 32e200bd6e44 ("KVM: arm64: Enable support for guest_memfd backed memory")
Signed-off-by: Steven Price <steven.price@arm.com>

---
Changes since v4:
- Remove the arm64 memslot check that requires mmap-capable guest_memfd;
  Realms can use private-only guest_memfd backing.
---
 arch/arm64/kvm/mmu.c | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
index 1db10d8d6db7..40e6159f4aed 100644
--- a/arch/arm64/kvm/mmu.c
+++ b/arch/arm64/kvm/mmu.c
@@ -2838,13 +2838,6 @@ int kvm_arch_prepare_memory_region(struct kvm *kvm,
 	if ((new->base_gfn + new->npages) > (kvm_phys_size(&kvm->arch.mmu) >> PAGE_SHIFT))
 		return -EFAULT;
 
-	/*
-	 * Only support guest_memfd backed memslots with mappable memory, since
-	 * there aren't any CoCo VMs that support only private memory on arm64.
-	 */
-	if (kvm_slot_has_gmem(new) && !kvm_memslot_is_gmem_only(new))
-		return -EINVAL;
-
 	/* guest_memfd is incompatible with MTE. */
 	if (kvm_slot_has_gmem(new) && kvm_has_mte(kvm))
 		return -EINVAL;
-- 
2.43.0

