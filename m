Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608252;
	b=vJHa0EukoJOO5OGLj/a/1G3z03c3ZIbhfoFeTLrerjExl7VCqjJuyBia5WHawzYuuWzU
	 diWatqvgl+QmGiIhVREiuhBCLeFAPEAJypkbQXwz0B31FXBEEvXDHXvCQkNlgck5FiXZF
	 KagdLI7tL5Ndzp5MlSyD48v0kMZiJMeTSiHDvrbKhFhi743HYuzIRjt4vG/uPOea75nBr
	 V7ohVrScKPVq4NeqEZqrNscm2oVFl9CLlL/Iwsi1AmYi8BTdmCaG/7rmKB47xdc+4m7DS
	 1xYnPbnH5m50L62zW89aWRqT1JhqSl81SMSxyuC5lTNf/8w/FYfk6taroFzHB8DPgBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608252;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=a5OzAH5vlDOsfz3BM2hP4ovbw//gmvvDB5XaJ6ecDX4=;
	b=g56TwoKjYlgxv0XEhfGOCOx8Vgv/Fzc0fB9TiFv8J9717aot+XJD9Pj3sIx1rUVEoeQv
	 GdDdzl9Y/1cBRvdx5IGZMJkdWn1AE29Gw9Lbn8B+yhFLXn8ARYDFt25UjZWtWNH4TwR4q
	 4GQGe41R60a2yDvKPDbNNCy2ZiM4DGws0Vbez7BtvT+IgYQhHdnsVqQx7kKX/sVBW6qSL
	 5+OZazQhTZDY/JxbzBQyF6uizhYSc/62bgbRKNQwxPHZk1pTiYIVKhNrr6E0pMbObI/Hw
	 5OtMyzqPboiVu5bH6pGn8KsKFqrpacggaNGS6/TnPfYrjvRF5M0NsdOJTQ34BUpUR4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=d3xB47cL;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A82D1606A32D
	for <kvmarm@lists.linux.dev>; Fri, 18 Dec 2026 15:37:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A82D1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=d3xB47cL
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 332951476;
	Fri, 18 Dec 2026 07:37:28 -0800 (PST)
Received: from e133894.arm.com (e133894.arm.com [10.2.80.62])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 527033F86F;
	Fri, 18 Dec 2026 07:37:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797608250; bh=3SifK9HcplKJj6RtDOiG94yx13NYFBV482+89PZnQMw=;
	h=From:Subject:Date:To:Cc:From;
	b=d3xB47cLYj8J8N9r3SyMjVh/T47FalVtB3OSvFVMxSoMevV7wl5ul2qb8ESFPbcye
	 Y/JrPCMo9bYC1WRy4KTsgalQqUtm/3jpSAnIkHpW1LqJ1H0OqKdJ8NIg9HDStKBtar
	 itNO+wXr1O4Igsl3tk9adqY4vklg7Z404XtDvTvE=
From: Sascha Bischoff <sascha.bischoff@arm.com>
Subject: [PATCH v2 00/10] KVM: arm64: Fix VGICv5 IRS setup and irqfd
 capability reporting
Date: Fri, 18 Dec 2026 15:36:50 +0000
Message-Id: <20261218-kvm-vgicv5-fixes-v2-0-99358ca7fa6b@arm.com>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIABJTJWsC/2WNwQ6CMBBEf4Xs2TW0AQqe/A/DAeoCq4GaFhsN6
 b/bYjx5fJmZNxs4skwOTtkGljw7NksEechAT90yEvI1MshcVkKKAu9+Rj+y9iUO/CKHg6JSVlK
 pnnqIs4elPYirS/tl9+xvpNfkSY2J3Wrse//0IvV+evWv9wJzLEjUihrRUD2cOzsftZmhDSF8A
 CHxFTLAAAAA
X-Change-ID: 20261214-kvm-vgicv5-fixes-f7e526277beb
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
Cc: Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, kvmarm@lists.linux.dev, 
 kvm@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Sascha Bischoff <sascha.bischoff@arm.com>
X-Mailer: b4 0.15.2

This series fixes three issues in VGICv5. The virtual IRS can
advertise a wider physical address range than KVM supports. VPE setup
writes the virtual 1ofN control even when the host IRS lacks that
feature. KVM also advertises irqfd resampling on the VM fd even though
hardware handles interrupt deactivation without notifying KVM. The
series also simplifies the virtual IRS register emulation and adds
selftests for the PA range and irqfd capability.

Patch 1 adds a PA range helper for the IRS and ITS. KVM gives us the
address width in bits, and the helper picks the largest PA_RANGE
encoding that fits within that limit.

Patch 2 uses the helper for the virtual IRS. The sanitised CPU PARange
can be wider than the address range KVM can support for a guest. Use
KVM's limit to choose the default IRS_IDR0.PA_RANGE and reject values
above that limit when userspace restores IDR0.

Patch 3 checks the default PA range against KVM_CAP_ARM_VM_IPA_SIZE
and tries each encoding through the IRS register attributes. Accepted
values should read back as written. Rejected writes should leave IDR0
intact.

Patch 4 simplifies SPI selection. The virtual IRS owns every SPI
starting at ID zero, so its SPI count is the exclusive upper bound for
SPI_SELR.  The same check rejects every ID when there are no SPIs.

Patch 5 simplifies IST_CFGR validation to match what the virtual IRS
advertises. It checks for a linear table with 4-byte entries and keeps
checking the LPI ID width against the limits in IDR2.

Patch 6 introduces a descriptor helper for unimplemented IRS registers
that read as zero and ignore writes.

Patch 7 keeps the virtual IRS registers in their encoded form. A split
write to IST_BASER can then merge the new half directly into the
stored value, and migration can compare the masked register values
directly.

Patch 8 checks for virtual 1ofN support before writing IRS_VPE_CR0.DPS
during VPE setup. When the host IRS supports targeted routing only,
there is no DPS write to wait for before setting up the doorbell.

Patch 9 reports irqfd resampling as unavailable on the VM fd as soon
as VGICv5 creation succeeds. Hardware handles interrupt deactivation
without notifying KVM, so KVM has no way to deassert the resampled
interrupt and signal the resamplefd. It also rejects userspace
attempts to configure a resamplefd with a GICv5 guest.

Patch 10 checks the resampling capability before and immediately after
VGICv5 creation. It also checks that the system fd still reports
resampling support. After VGICv5 initialisation, it checks that
resampling assignments fail with EINVAL and that ordinary irqfd
assignment and deassignment still work.

These changes are based on the kvmarm-7.5 tag in the KVM/arm64 tree.

I built each patch in turn and ran the arm64 KVM vgic_v5 selftests on
the Arm GICv5 FVP. The tests passed at each step, including the new
IRS PA range and irqfd resampling checks.

Thanks,
Sascha

---
Changes in v2:
- Patch 9: Reject KVM_IRQFD assignments with KVM_IRQFD_FLAG_RESAMPLE
  on VGICv5 with EINVAL.
- Patch 10: Check that a resampling assignment with valid eventfds
  fails with EINVAL, then assign and deassign a plain irqfd on the
  same GSI.
- Link to v1: https://patch.msgid.link/20261217-kvm-vgicv5-fixes-v1-0-4e187e919e8f@arm.com

---
Sascha Bischoff (10):
      KVM: arm64: gic-v5: Add a shared PA range helper
      KVM: arm64: gic-v5: Derive IRS PA range from KVM's address limit
      KVM: selftests: Check VGICv5 IRS PA range
      KVM: arm64: gic-v5: Simplify SPI selection for the single virtual IRS
      KVM: arm64: gic-v5: Simplify validation of the guest IST format
      KVM: arm64: gic-v5: Add a helper for RAZ/WI IRS registers
      KVM: arm64: gic-v5: Store encoded IRS register values
      KVM: arm64: gic-v5: Gate VPE selection control on virtual 1ofN
      KVM: arm64: vgic-v5: Report irqfd resampling as unsupported
      KVM: selftests: Check irqfd resampling capability on VGICv5

 arch/arm64/kvm/arm.c                               |  17 +-
 arch/arm64/kvm/vgic/vgic-init.c                    |   3 +
 arch/arm64/kvm/vgic/vgic-irs-v5.c                  | 521 +++++++--------------
 arch/arm64/kvm/vgic/vgic-v5-tables.c               |   7 +-
 arch/arm64/kvm/vgic/vgic-v5.c                      |  34 +-
 arch/arm64/kvm/vgic/vgic.h                         |   1 +
 include/kvm/arm_vgic.h                             |  84 +---
 tools/testing/selftests/kvm/arm64/vgic_v5.c        |  75 +++
 tools/testing/selftests/kvm/include/arm64/gic_v5.h |   1 +
 9 files changed, 311 insertions(+), 432 deletions(-)
---
base-commit: fac859ecd6fe989a322ca8c9e8dfb2a3428bf207
change-id: 20261214-kvm-vgicv5-fixes-f7e526277beb

Best regards,
--  
Sascha Bischoff <sascha.bischoff@arm.com>

