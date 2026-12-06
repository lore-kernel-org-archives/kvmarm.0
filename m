Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796565252;
	b=mE2dYXWKzx4j9AD9lNO+6NM1QFOjWM+mu48fvI0tUZnpJT2nUMPVagcY6e9EBUA3I0Co
	 VUDlwjkQATjok5u2EvXqYb3gqpYyV9f5Y9MIHl6vbo5CB/NvP7jx7ioM5SGRDfBv9JcD5
	 h7QkjcWjBx6pbT+aYZpaDMDt6S+xOmVKFNMc+PItJP0uvjeVUP61uepTNfJSjW55X1lYc
	 WAtipIKZJOEo0JNAkK7ql3vO/Nb3f+VUKndmdhpk1vEpvo8Bi6QNIBGSGC93V8vlYWFs2
	 lW/O2DtUNSPgJhS4uPjfiQdrG1WwWX45On3r6fobDNHMgBu7P02Qs2T1K//IXo7rF1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796565252;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=y45O7ejyAMyUoxJsbIjHjcu+tluEAW8T/+lF/jkYQVI=;
	b=WJp4F7O72AAvbeNrAS1wX1S0gxoD693YRSp7Ic1J49DTLDVsJW7QZ+5ddTLZAKCSD0LM
	 DU+c+lYILXTPFJjqTCkxp42XqWu23LLrUhJGNHVsHwfu+wWTpb7TD8vDvo12OM9bTdX6c
	 NRW/5n4hdO35QRMRNZoP4uAV7eaBEeFJJAJH1EH10T/vaFnmoFd2BcNg6xk4IbedH3qh8
	 3f2E11G/+TJWNvO3K+s0Q11zkdmMLkLHk1BOeupk1kQ5UQ7AH6aZ8Kyq8kIKdOsE75Yt+
	 Y8r27R2J0R0mx9j8rTn7A8RkFqVQK/8oF4YEUbPVH10DoE2B9yqHdUvFxUh4v744rBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="s/c5env4";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AD3D5606A680
	for <kvmarm@lists.linux.dev>; Sun,  6 Dec 2026 13:54:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD3D5606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=s/c5env4
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id DAF2A1477;
	Sun,  6 Dec 2026 05:54:06 -0800 (PST)
Received: from entos-yitian-01.Arm.com (unknown [10.168.196.233])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id A6FB63F632;
	Sun,  6 Dec 2026 05:54:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796565249; bh=avwWOl3KKAt0cGJEpF6DcEOFS2HJ0VtIbul6fWqufYY=;
	h=From:To:Cc:Subject:Date:From;
	b=s/c5env4OzMfWXrDahASMPUrf6Lbl80NCw9+9hwjWRFBHEawRuTiO0zV7aPuN0L0q
	 7y5dV6sZs+NTCKOL/8niZ36rBdH9UscO1jfa2g2oCmNa7PS8joENyvVkQchiz5qxkq
	 JOJGV+fTa3XdkGdaf7c0VB/l/YZO2xI4hhj2maSw=
From: Jia He <justin.he@arm.com>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>
Cc: nd@arm.com,
	Jia He <justin.he@arm.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Radu Rendec <radu@rendec.net>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Shuah Khan <shuah@kernel.org>,
	Ricardo Koller <ricarkol@google.com>,
	Andrew Jones <andrew.jones@linux.dev>,
	kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 00/10] KVM: arm64: GICv4.1 vSGI error handling and VGIC state fixes
Date: Sun,  6 Dec 2026 13:53:44 +0000
Message-Id: <20261206135354.1519499-1-justin.he@arm.com>
X-Mailer: git-send-email 2.34.1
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

This series fixes GICv4.1 vSGI error handling and VGIC state
synchronisation bugs.

Patches 1-4 handle ITS and redistributor failures in the vSGI code.
Previously, KVM ignored failed pending queries and only logged command
queue errors, including failures to clear pending state when moving a
vSGI to SW. On failure, KVM now keeps interrupt state consistent and
marks the VM dead.

Patches 5-7 fix missed or unwanted interrupts when enabling the
distributor or switching vSGIs between HW and SW, for both guest writes
and userspace restore:

- Patch 5: interrupts made pending while the distributor is disabled
  were not delivered after re-enabling it.
- Patch 6: SGI enable/disable writes from the guest or userspace did
  not reach the ITS for direct vSGIs.
- Patch 7: userspace writes to GICD_CTLR did not switch vSGIs between
  HW and SW (depends on patch 6 because userspace restores GICD_CTLR
  before the SGI enable bits).

Patches 8-10 update the KVM selftests: patch 8 fixes GIC write-one
register helpers in the selftest library, and patches 9 and 10 add
selftests for the fixes above.

Patch 2 touches drivers/irqchip and is needed by the following KVM
patches. I'd suggest taking the whole series through the kvmarm tree,
with an ack from the irqchip side.

Testing (on GIC-700 / GICv4.1):

- Existing and new vgic selftests plus guest boot and vSGI traffic pass.
- vgic_dist_reenable fails without patch 5 (SPI, vtimer PPI, and LPI
  are not delivered).
- vgic_sgi_restore fails without patch 6 or 7: without patch 6 the
  guest takes a disabled SGI in enable-warm and enable-guest (and in
  enable-cold with patch 7 applied). Patch 8 was verified separately.
- Patches 1-4 and patch 6's error paths were tested with local fault
  injection failing the Nth pending query, activation, pending
  transfer, or VSGI command on a 4-vCPU VM (triggered by userspace
  GICD_CTLR write or guest toggle under concurrent SGI traffic).
  Without patch 4 or patch 6's error handling, the guest takes an SGI
  twice after switching to SW or takes a disabled SGI. With them, the
  userspace write or KVM_RUN returns -EIO, the VM is marked dead, and
  no warnings or leaked IRQs occur.

Jia He (10):
  KVM: arm64: Preserve vSGI state when pending queries fail
  irqchip/gic-v3-its: Propagate vSGI command queue failures
  KVM: arm64: Stop vSGI enablement on state transfer errors
  KVM: arm64: Check clearing the pending state of vSGIs moved to SW
  KVM: arm64: vgic: Queue pending interrupts when the distributor is
    enabled
  KVM: arm64: vgic: Pass the enable state of HW SGIs to the ITS
  KVM: arm64: Synchronize vSGI state when restoring GICD_CTLR
  KVM: arm64: selftests: Avoid read-modify-write for GIC write-one
    registers
  KVM: arm64: selftests: Add vgic_dist_reenable test
  KVM: arm64: selftests: Check SGI delivery after VGIC restore

 arch/arm64/kvm/vgic/vgic-mmio-v2.c            |   4 +-
 arch/arm64/kvm/vgic/vgic-mmio-v3.c            |  36 ++-
 arch/arm64/kvm/vgic/vgic-mmio.c               |  69 ++--
 arch/arm64/kvm/vgic/vgic-v4.c                 |  71 ++--
 arch/arm64/kvm/vgic/vgic.c                    |  38 +++
 arch/arm64/kvm/vgic/vgic.h                    |   3 +-
 drivers/irqchip/irq-gic-v3-its.c              |  26 +-
 tools/testing/selftests/kvm/Makefile.kvm      |   2 +
 .../selftests/kvm/arm64/vgic_dist_reenable.c  | 228 +++++++++++++
 .../selftests/kvm/arm64/vgic_sgi_restore.c    | 306 ++++++++++++++++++
 .../testing/selftests/kvm/lib/arm64/gic_v3.c  |  14 +-
 11 files changed, 740 insertions(+), 57 deletions(-)
 create mode 100644 tools/testing/selftests/kvm/arm64/vgic_dist_reenable.c
 create mode 100644 tools/testing/selftests/kvm/arm64/vgic_sgi_restore.c


base-commit: eedaa7d61f1ec8ae053a9ece0d553785350ac486
-- 
2.34.1

