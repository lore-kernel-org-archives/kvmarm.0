Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796748755;
	b=KNfryCi8cymomEGeynDIf3vwg26REWhgsKoDs6/me9IWxgl3i7ZJHqJHA5kM++ngqyhO
	 l0ZsVfRllVQPTKaBE7ZFSoc7LbVMg5qBedhLmONp2KGM/wZjX60F/Qt5kOp0WPEMdvkfd
	 AhfY69Fwd602RKADFZaNpgoyPJjoWpOCMCP0mJXL3nZuP+uZKFEp8nIGLSjfsJslSzbGX
	 UFK8ohlR5WNcEImMx+K+CICTfQxFv8W78AmSQYOjLNLgoxQAThhWLyq7HuLb4iOBwP87O
	 o3ZuDiACAXeT5Ah0Gyss3NrOMMmnQy8yWGlJ3oLxgp99kzBZNC4Szr3/wX8iCW1eO1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748755;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=Z0TmscMZAkk4OmDexP6iWLTfcEDbVbDAncE0/DIeL8g=;
	b=4QsMtcKiqmPJv3kEExRF0tSd6jSSTiOrR1xy0sk8wLu5n/d4pHSrkp+SoVtHGkLHo1jq
	 N07EmyEKCe1Ea9l8QmFSYxWCrhz/n6EtB06nffueHhU770LBNfDDP8lpi1aB8JKgHomce
	 g5qN219rWgzxZt2xRT2embdZoigphGZjYVYBP6FGO/WOpTi7QHbSUWuR4e48OJT5DnnI8
	 ek5AA+/UtnS/S1PdCmZn4etipbFMvv4KnuzeD02jjXqK9TAGtunm4zA1cGFecWyujXoMe
	 HFr1cQyhi3n/6Gsnyp2LVztdmtBNWn1dcfeJyxMqVw3CYrZx0gMjAhyXhqhRNjV39EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="le/46DQf";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3616F606A339
	for <kvmarm@lists.linux.dev>; Tue,  8 Dec 2026 16:52:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3616F606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=le/46DQf
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 858991476;
	Tue,  8 Dec 2026 08:52:30 -0800 (PST)
Received: from LeoBrasDK.cambridge.arm.com (LeoBrasDK.cambridge.arm.com [10.2.212.21])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 304FC3F86F;
	Tue,  8 Dec 2026 08:52:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796748753; bh=cbJ8vMqFMG086D+xMSgoeqSBG16sxCdRU1Y3Atwdy8g=;
	h=From:To:Cc:Subject:Date:From;
	b=le/46DQf5Q9I4GrYJRqgmdF5hv5txCt5bLNtrgrlY/lp0lnZx8YMOBzj+rwwt0vfR
	 z8r/yAYnCcyDr0+DAZpoRRt7b+ELMxWQrv44XG40QOgjexr+zKYiclX0RN57/1RUi2
	 6vXvJXKCclOGRTqzctx16blTlKh2O4Mon7dA5994=
From: Leonardo Bras <leo.bras@arm.com>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Leonardo Bras <leo.bras@arm.com>,
	Xuheng Li <xuheng@cs.columbia.edu>
Cc: linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev
Subject: [PATCH v5 0/3] Optimize S2 hugepage splitting, introduce skip-level flags
Date: Tue,  8 Dec 2026 16:50:42 +0000
Message-ID: <20261208165047.3499840-2-leo.bras@arm.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4756; i=leo.bras@arm.com; h=from:subject; bh=cbJ8vMqFMG086D+xMSgoeqSBG16sxCdRU1Y3Atwdy8g=; b=kA0DAAoW7HZo80cCoa8ByyZiAGsYNVujvmf/4yTNAcauUZlb+jLo9VMQl2sgvudB3n2DvsJSe Yh1BAAWCgAdFiEEHeKfqgz3lGjE1Pig7HZo80cCoa8FAmsYNVsACgkQ7HZo80cCoa+3BAD/c1Kk M0sbEMIDNHmYd+oGCUgnnAHa9C6Lz3fUE+V/1EUA/RrHZr41lpyCmGZyQRO+Z/PFbnJGZ6ZILUG 4Lkl1e4EL
X-Developer-Key: i=leo.bras@arm.com; a=openpgp; fpr=36E6C95AE0F111CC5B6F4D2E688C33F8A0C5B0C5
Content-Transfer-Encoding: 8bit

While playing with dirty-bit tracking, I decided to take a look on how page
splitting works. Found out all entries are walked, even though we don't need
to walk the level-3 entries, as they don't need to be split. 

This patches' idea is to introduce new walking flags to skip pagetable
levels 0-3.

Optimization measured on two scenarios involving eager-splitting on a
VM with 32 memslot of 2GB (total 64GB), and vcpu per slot:
- Scenario 1: No manual protect, whole memslot split at dirty-track enable
  (KVM_SET_USER_MEMORY_REGION2 ioctl with KVM_MEM_LOG_DIRTY_PAGES)
  - Split happens only once, whole region
  - Evalutes improved batch performance of splitting
- Scenario 2: Manual protect, split happens during every dirty-bit clean
  (KVM_CLEAR_DIRTY_LOG ioctl), average for 2 iterations.
  - Split called multiple times, for smaller 64-page sections.
  - Evaluate improved performance for multiple calls

Scenario 1, improvement on dirty-track enable ioctl for the memslot:
- Memory was already split (4k pages):  -45.24% runtime
- THP backed memory:                    -27.80% runtime
- 64x1GB hugetlb memory:                -29.17% runtime

Scenario 2, improvement on dirty-log clean ioctl for the memslot:
- Memory was already split (4k pages):  -42.39% runtime
- THP backed memory:                    -28.77% runtime
- 64x1GB hugetlb memory:                -28.79% runtime

For collecting above numbers, the following script was ran in both vanilla
and patched kernels, with kernel parameter 'default_hugepagesz=1G', on an
TX2 with 128GB RAM.

--- dirty_test.sh
#!/bin/bash
filename=$(uname -r |cut -d'-' -f 4-)

run_test(){
  base_test="./dirty_log_perf_test -b 2G -v 32 -m 6 -m 8"

  # Manual cleaning disable
  ${base_test} -g
  ${base_test} -g -s anonymous_thp
  echo 64 > /proc/sys/vm/nr_hugepages  
  ${base_test} -g -s shared_hugetlb
  echo 0 > /proc/sys/vm/nr_hugepages

  # Manual cleaning enable
  ${base_test}
  ${base_test} -s anonymous_thp
  echo 64 > /proc/sys/vm/nr_hugepages  
  ${base_test} -s shared_hugetlb
  echo 0 > /proc/sys/vm/nr_hugepages
}

run_test 2>&1 | tee ${filename}
---

Above dirty_log_perf_test command is the standard kvm selftest found in the
kernel tree. It tested the following guest modes:
Testing guest mode: PA-bits:40,  VA-bits:48,  4K pages
Testing guest mode: PA-bits:40,  VA-bits:48, 64K pages
(Modes with PA-bits:36 were discarted in this version, given the amount
of RAM being used for testing, and the similarity of previous results)

Performance numbers from above modes were used to calculate average showed
in the optimization improvements.

Changes since v4:
- Added Suzuki's R-b
- Receive as parameter the number of last-levels to skip (Oliver)
- Instead of using a bit for each skippable level, use a 3-bit field with
  enconded uint of last levels to skip (Oliver)
- Rebased on top of v7.4-rc6
v4 Link: https://lore.kernel.org/all/20261106161240.1345126-1-leo.bras@arm.com/

Changes since v3:
- Check if root level should be skipped,
- Improve commit messages (Marc)
- Improve skip_level documentation (Marc & Wei Lin)
- Improved skip_level code (Marc)
- Dropped skip_children explanation in the cover letter (Dev)
- Rebased on top of v7.3-rc5
v3 Link: https://lore.kernel.org/all/20260708134101.2514759-1-leo.bras@arm.com/

Changes since v2:
- Rebased on top of v7.2-rc1
- Improved testing, added more memory, re-tested
  - Now: 32 vcpus @ total of 64G
  - Before: 1cpu @ 16G
v2 Link: https://lore.kernel.org/all/20260618131447.764085-1-leo.bras@arm.com/

Changes since v1:
- Fixed inverted flag verification priority (Sashiko)
- Fixed incorrectly skipping POST call if level was skipped (Sashiko), and to that
- New pre-patch that changes goto-out -> return to avoid re-testing walk_continue 
v1 Link: https://lore.kernel.org/lkml/20260610202112.2695205-2-leo.bras@arm.com/

Changes since RFC:
- Changed approach from return value to walk flags (Will Deacon)
- Discarted skip_child approach (Oliver Upton)
- Measured in real hardware, and from userspace perspective (Marc Zyngier)
- Better explanation of what and how numbers were collected
RFC Link: https://lore.kernel.org/all/20260515195904.2466381-1-leo.bras@arm.com/

Thanks!
Leo


Leonardo Bras (3):
  KVM: arm64: Avoid re-testing walk_continue
  KVM: arm64: Add support skipping last levels on a table walk
  KVM: arm64: Make stage2_split_walker() skip unnecessary walks

 arch/arm64/include/asm/kvm_pgtable.h |  3 +++
 arch/arm64/kvm/hyp/pgtable.c         | 28 +++++++++++++++++++++-------
 2 files changed, 24 insertions(+), 7 deletions(-)


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.56.1

