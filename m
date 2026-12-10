Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900859;
	b=ETCLToYuS8chyFU0c/NYTdl7i+A67soj85Cjw6wR4Z9gUxKjaF1X/XNZZyJNy75ORO1U
	 iQIJBYIgcqCy//7MjHoP4B5ieKb9JrDqj+FfH782/e+fdHK+FzzjZCpgMKYlpvhimCWw7
	 FdhoJ6mMV2aWPXfc4WJOd+kRRnrbqpAjAUECIIKChUdpzOWcN+EyUiycMhcyf0k014CwA
	 JYuOOwXJGzctjC6u8K5DMVonBwrwprkyISFyP5P82S/VvjBuRvOp6K/4hBPwrVwSooWI9
	 d7HrOnhcrnfjIyf2UkyeI1J4gAJUDYiNgcYw+hNJAzku6HBo0yxnDxSgKDFRI9URYIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900859;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=qHAEtYyxWSNrI0qpVJHtdJqDoxRIg39nAHPSZJyp+Ic=;
	b=iGwJfEybvic6GmBv2L+sCU/0aIJpF5XQ542fMp0qQeCe3ZCvaHpdDi3BhuFbocI19nbQ
	 bLzDM0rQuEOcLsGH3O1VCwRsdk7MkEmMVcU1UoDey0K69AnW1ZCjUywlk4ZAmIsesz6Oy
	 0s8P4grUNUyHZbw7QaiGci9Z8FAtP7WVcZbK0rSMAi7WJS8ZpyfboLPUol+5IOdmgVpPZ
	 e2Cbkyt28cNukazMLfKvyWDLERXG2b7h4Jfc1YtvrDwuvbxw7pIG/WKIqJwSGBZJJThf6
	 NI77FMn1BLwjDyGiSadj6rXI16mpPzITmBiIJGQBy4+Xz17SW8OGyNM5CogQV4Mgj/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Brus3YnF;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A7E4C606A323;
	Thu, 10 Dec 2026 11:07:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7E4C606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Brus3YnF
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id ED1B61476;
	Thu, 10 Dec 2026 03:07:33 -0800 (PST)
Received: from e122027.cambridge.arm.com (e122027.cambridge.arm.com [10.0.129.60])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 203F83F7B4;
	Thu, 10 Dec 2026 03:07:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796900856; bh=2MX36BSJQIDC7/xXMhBCitDdDbCy3phuMqkJRF26DqY=;
	h=From:To:Cc:Subject:Date:From;
	b=Brus3YnFAQddz0ICE5Hi0n4pN8laQKeixGM3kG353hCXeAzdApS3A1jU59dW+ouMk
	 3D4V24XgO+FtqEKaIBKzeUg+h4X8THfMRWAQWFenQdOO/J9xrEeJbAZjsV0GznveIJ
	 TV9I8zv80n6+c6VamREntI1Gq+mZbPemSHLfZJ3w=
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
Subject: [PATCH v7 00/11] KVM: arm64: CCA: Prepare Realm memory management
Date: Thu, 10 Dec 2026 11:07:10 +0000
Message-ID: <20261210110722.31693-1-steven.price@arm.com>
X-Mailer: git-send-email 2.43.0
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

This series adds the memory management plumbing for CCA, building on the
basic RMM support [1]. Thanks to everyone who reviewed and tested the
earlier versions. Although the changes are relatively minor this time, I
haven't kept the Tested-by tags as I'd appreciate it if you could double
check everything still works.

The patches introduce internal Realm VM state, prepare Realm stage-2
setup and teardown, and provide RTT mapping and invalidation helpers.
Realm memslots are restricted to the lower half of the IPA space because
the protected and shared halves alias each other. The final patch
connects the helpers to KVM's stage-2 MMU operations.

This is the memory management portion of the larger Realm host series.
Realm descriptor creation, REC entry and exit, activation, and the new
uAPI follow in the integration stack. This series alone does not enable
Realm creation.

The integration branch [2] includes Realm creation, REC entry and exit,
and the remaining host support on top of this series. The MM branch [3]
contains just this series.

Changes since v6:
- Clarify which Realm lifecycle states are internal to KVM.
- Account the SRO allocation to the VM. Improve private invalidation's
  cache top-up retry and continue after an undelegation error.
- Serialize final Realm teardown with configuration changes. Correct
  the RTT walk at the end of a partial range, and retain references
  to root RTT pages that may remain delegated on teardown failure.
- Retry mapping an already delegated page instead of assuming another
  vCPU installed its mapping. Pin remaining pages when failed
  undelegation leaves progress unknown.
- Warn and reject unexpected Realm access-flag faults.
- Add Reviewed-by tags from Jonathan Cameron, Kohei Enju, Suzuki K
  Poulose and Fuad Tabba.

Changes since v5:
- Drop the guest_memfd mmap patch altogether.
- Move RTT teardown after the RTT mapping and invalidation helpers.
  Private invalidation can top up its local cache after dropping
  mmu_lock, then restart the RTT walk. Shared invalidation retains
  atomic splits and its block-unmap fallback.
- Move protected VM fault lock, cache, pre-fault and stage-2 debugfs
  decisions into a separate VM flavour patch. The Realm fault and
  stage-2 operations patches now focus on Realm-specific behaviour.
- Add Reviewed-by tags from Suzuki K Poulose and Fuad Tabba.

Changes since v4:
- Permit private-only guest_memfd backing by dropping the arm64 memslot
  check that previously required mmap-capable guest_memfd.
- Restrict Realm memslots to the protected IPA half and advertise Realm
  private-memory support in separate patches. Remove the early
  post-creation Realm memslot change restriction; faults validate the
  guest_memfd state when mappings are made.
- Unmap only private mappings during Realm teardown. Drop RTT folding
  during unmap; shared invalidation uses atomic splits and unmaps the
  enclosing block if a split cannot be allocated.
- Preserve completed RMI mappings on partial failure or interruption,
  and account for partially mapped writable backing memory.
- Skip stage-2 debugfs dumps for Realms because the host cannot read
  their RTTs.

Changes since v3:
- Keep pKVM-specific protected VM handling in the nVHE path and move
  stage-2 destruction dispatch before basic Realm infrastructure.
- Derive the Realm RTT start level from VTCR, matching KVM's minimum
  two-level stage-2 layout for narrow IPAs on 64K-page hosts.
- Split Realm guest_memfd and userspace-backed faults into dedicated
  paths, leaving the native fault handlers unchanged.
- Unmap earlier shared mappings when a later RMI map call fails.
- Clarify the early memslot validation rationale and the arm64-wide
  effect of in-place guest_memfd conversion.

Changes since v2:
- Move RMM mode reservation and RMI availability and feature checks to
  the integration stack.
- Require mmap-capable guest_memfd backing for all arm64 VMs and route
  all guest_memfd faults through gmem_abort().
- Store the Realm Descriptor physical address from initial Realm setup,
  and improve SRO cleanup and RTT teardown error handling.
- Use a local MMU cache for RTT invalidation, handle failed splits, and
  validate returned RTT levels.
- Bound protected RMI mapping calls to the encoded range and tighten
  RTT creation, retry, and error handling.
- Split common stage-2 destruction dispatch into its own patch before
  registering the Realm stage-2 MMU operations.

Changes since v1:
- Add a guest_memfd prerequisite patch that checks whether the backing
  file supports mmap when preparing an arm64 memslot.
- Combine the RMI availability and feature checks into one patch, and
  move Realm vCPU feature restrictions to the integration stack.
- Correct Realm IPA sizing and RTT teardown, including teardown before
  activation, RTT accounting, and handling of missing or folded RTTs.
- Rework RTT mapping to respect IPA and physical alignment, handle
  partial RMI progress, and retry interrupted operations.
- Preserve private mappings when a Realm guest_memfd memslot deletion is
  rejected, and tighten Realm fault handling and stage-2 destruction.

[1] https://lore.kernel.org/all/20261007073537.2454351-1-suzuki.poulose@arm.com/
[2] https://gitlab.arm.com/linux-arm/linux-cca
    branch: cca-host-mm/v7/integration
[3] https://gitlab.arm.com/linux-arm/linux-cca
    branch: cca-host-mm/v7/mm

Steven Price (7):
  KVM: arm64: Dispatch stage-2 destruction by VM flavor
  KVM: arm64: CCA: Add basic infrastructure for creating a realm
  KVM: arm64: CCA: Add Realm RTT mapping and invalidation helpers
  KVM: arm64: CCA: Destroy RTTs
  KVM: arm64: CCA: Advertise private memory support for Realms
  KVM: arm64: Select protected VM behaviour by VM flavour
  KVM: arm64: CCA: Support runtime faulting of memory

Suzuki K Poulose (4):
  KVM: arm64: CCA: Introduce Realms
  KVM: arm64: Pass range filter to stage2_unmap_range
  KVM: arm64: CCA: Restrict Realm memslots to the lower IPA half
  KVM: arm64: CCA: Add Realm stage-2 MMU operations

 arch/arm64/include/asm/kvm_emulate.h |  29 +
 arch/arm64/include/asm/kvm_host.h    |  27 +-
 arch/arm64/include/asm/kvm_mmu.h     |   4 +-
 arch/arm64/include/asm/kvm_rmi.h     | 107 ++++
 arch/arm64/kvm/Kconfig               |   1 +
 arch/arm64/kvm/Makefile              |   2 +-
 arch/arm64/kvm/arm.c                 |  13 +-
 arch/arm64/kvm/mmu.c                 | 322 +++++++++--
 arch/arm64/kvm/pkvm.c                |   2 +-
 arch/arm64/kvm/psci.c                |   3 +-
 arch/arm64/kvm/ptdump.c              |   4 +-
 arch/arm64/kvm/rmi.c                 | 837 +++++++++++++++++++++++++++
 drivers/firmware/arm_rmm/rmi.c       |  10 -
 include/linux/arm-rmi-cmds.h         |   8 +
 14 files changed, 1308 insertions(+), 61 deletions(-)
 create mode 100644 arch/arm64/include/asm/kvm_rmi.h
 create mode 100644 arch/arm64/kvm/rmi.c

-- 
2.43.0

