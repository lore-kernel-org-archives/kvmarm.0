Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797507551;
	b=LVRmsK5PBUzz/d/8rfo2QE7N16TNsQSiCTPQNmCHpW9EeW1/YQOg/GatBkuz/JFYGI6e
	 UINIfXsJnjBq2kc3hGQz6hKumcC3EGsnmgFKEh7edMxHZQi1Z6KEchiwV+NoOhr2S0MJW
	 3d2q91s+XztS1P6KOyXMlvmQVCYZgNcfPbkRdUOcZe51piZjJKv72wwfHLWdLP/YHU4Qu
	 Q9LnmSTj95Een/VVZY49ESEBDFZVl0LqRPQZsljaEq7py8to5Lm9itxt82mMnZxwe/vR0
	 10zim8WKj8DVa9BAzBh85KGSts2cRZEoeKlXhegGJN1EF+Xmkb/fCR3eNfauk7PlN5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507551;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=Wv/0ctNPP7m4vS4KuCYRujV+ClOkzw80fAdfmTbpkQ0=;
	b=4aA7rM6yLkS5/qvse2EGQrT3GbtAM/iUcZR3AqHs5G9o9K1gvI0ZOW88EYzuMvm/vSYM
	 jPnXeJjP+XwxHL0PJ+h8Z7oscYTyBNS2UC1nnx7QfvbAt9+yAfzhJVvfL6vBDJm1RAt4l
	 zmU0TZAGrt4bJXxMVv+tZbck8xh8S9fBRoxlfz5twNdoZmJXBmuv2s/gcqAtGw1THWUP/
	 4uJlibvtQf7DPr6TlDVvjNc+2hmrSvyMVM24VjxZx3ojXDVcwanMAI+5QethDTQx57EQ7
	 AslwDaMc0YN7B4Ag5DKwIMnPqPLGeJCwZ4bBu3mmOzTtwlI/S8OSebwrFwpNYfT3fJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=kvnyTTXG;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 80C0B606A31D
	for <kvmarm@lists.linux.dev>; Thu, 17 Dec 2026 11:39:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80C0B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=kvnyTTXG
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 352121476;
	Thu, 17 Dec 2026 03:39:07 -0800 (PST)
Received: from e133894.arm.com (e133894.arm.com [10.2.80.62])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 823AA3F86F;
	Thu, 17 Dec 2026 03:39:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797507549; bh=WS6etH3xV+UI+bxne+P12zh7q3yh8ZajLDp007vp3OE=;
	h=From:Subject:Date:To:Cc:From;
	b=kvnyTTXGsSj+clcg+5PmupYWx4j0sef8QO1iyWafkb4ExdlwvMUrS/Z7uVB5Mf+i4
	 Bvabr0mwvAoHoOx6qEvm8ON2R1QyEF1wtqOpCZTr+5xzPWjQu9XYVD0iEHR0MVF2HG
	 Ym+LbKgk0uusJ43lrRuRbyyXBFkD8EW/BRXN+dnU=
From: Sascha Bischoff <sascha.bischoff@arm.com>
Subject: [PATCH 00/10] KVM: arm64: Fix VGICv5 IRS setup and irqfd
 capability reporting
Date: Thu, 17 Dec 2026 11:38:27 +0000
Message-Id: <20261217-kvm-vgicv5-fixes-v1-0-4e187e919e8f@arm.com>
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
X-B4-Tracking: v=1; b=H4sIALPJI2sC/yXMUQrCMBCE4auUfe6CWWwDXkV8aOK0rmKVbA1Cy
 d0b6+PH8M9KhqQwOjUrJWQ1fc0Vrm0o3oZ5Auu1muQgvRN35Ed+cp405o5H/cJ49OikF+8DAtX
 snbAPtTpf/rZPuCMuvx8qZQN2FYe/dAAAAA==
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
interrupt and signal the resamplefd.

Patch 10 checks the resampling capability before and immediately after
VGICv5 creation. It also checks that the system fd still reports
resampling support and that ordinary irqfd assignment and deassignment
work after VGICv5 initialisation.

These changes are based on the kvmarm-7.5 tag in the KVM/arm64 tree.

I built each patch in turn and ran the arm64 KVM vgic_v5 selftests on
the Arm GICv5 FVP. The tests passed at each step, including the new
IRS PA range and irqfd resampling checks.

Thanks,
Sascha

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

 arch/arm64/kvm/arm.c                               |   4 +-
 arch/arm64/kvm/vgic/vgic-init.c                    |   3 +
 arch/arm64/kvm/vgic/vgic-irs-v5.c                  | 521 +++++++--------------
 arch/arm64/kvm/vgic/vgic-v5-tables.c               |   7 +-
 arch/arm64/kvm/vgic/vgic-v5.c                      |  34 +-
 arch/arm64/kvm/vgic/vgic.h                         |   1 +
 include/kvm/arm_vgic.h                             |  84 +---
 tools/testing/selftests/kvm/arm64/vgic_v5.c        |  67 +++
 tools/testing/selftests/kvm/include/arm64/gic_v5.h |   1 +
 9 files changed, 290 insertions(+), 432 deletions(-)
---
base-commit: fac859ecd6fe989a322ca8c9e8dfb2a3428bf207
change-id: 20261214-kvm-vgicv5-fixes-f7e526277beb

Best regards,
--  
Sascha Bischoff <sascha.bischoff@arm.com>

