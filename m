Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796719585;
	b=TtqMHAa9JFh3hY5O2Y/AeTPFpBz8l66JIGvW3PsvN5vF+oD7OgB3iu/jvDmOG9WMlil/
	 R1N5D3OY8tE7ODpULvNv6WOQcwih122KzVcdNH7ZPtNEBbe987qo9irumsxYz9WbQnuxZ
	 1Na8NHdhsiCJiPkMzucrjqOskufNEzCLIqEU8YsqUXvbd+omdstu6wkYtUSzQaRI94xPT
	 /FtIoaXzPMK5nyr2axK8UpXbphiKJiRNIxYxpnq/awEhvlGGW0A+mIMfkPqXMobkRGnKa
	 9D7Cai7gbqaC8nvFqBJ9giI2pgTA5LPCXcYVNpnMT7aGg9rgeKkYdNAIMrl7sixKvWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796719585;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ezKcVJPJgxKTVnBuphpjFzt5CyO9PQC2BY3PXoLAUZg=;
	b=ytkblItVV+RK52zdPGNmdzKO6HQ548Q0RrtI/ye0Wij6Y9dFB4bq/DJhmU9vom9IHRw0
	 jSI/qw7ji1SrW4xeHwDLuRq8ev5Urd2Gu2tYhE8lHmdrQEMvE8jAR3mgKZd5OLs9Yn/4U
	 KkHMPoaSAF2B22GQUbMwdAVmCkF9XYjB/2KrBKY8NjF+nqpCeV2mIyn6OuVBHoHcxaBKr
	 Yr3y/J5NCrrP5O1K8ngCU+fhPGDbygRurvVVf85LkNM8yGbH7+rOnEcZrf0oIawZ5RMrE
	 XvnhA4giBZSx3R9iPiBc+M+PUvOMbV+3F2jL642yg6p8TH/+wW8wWLjXTqGZu3kk1cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JcNFqzcX;
	arc=none smtp.remote-ip=95.215.58.50
Received: from mta1.migadu.com (out-50.mta1.migadu.com [95.215.58.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1402E606A336
	for <kvmarm@lists.linux.dev>; Tue,  8 Dec 2026 08:46:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1402E606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JcNFqzcX
X-Envelope-To: kvmarm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=EJnlU54/mGcNDqTnW96hOz863RihLxfHoTROmhUCRyc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796719583; v=1; x=1797324383;
 b=JcNFqzcX9Xjol/ravxc5sU60+aXMynl6g4oilmO98PgWPzB+V0FlmQphi8FnAf2AD6KAMazt
 7DWER2pZNO7zLBs7gWNpWHYwrqvtFyG0QIXZeCcAMvc7D6x+idyHiWRGTSEe56He+mozN1WtaU/
 BxhVK94+hC4OROBDRsgAWm0c=
X-Envelope-To: kvmarm@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 98389048b1aec167;
	Tue, 08 Dec 2026 08:46:22 +0000
X-Mizu-Trace-ID: 98389048b1aec167
X-Migadu-Flow: FLOW_OUT
From: Fuad Tabba <fuad.tabba@linux.dev>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>
Cc: Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Vincent Donnefort <vdonnefort@google.com>,
	Fuad Tabba <tabba@google.com>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/4] KVM: arm64: Fixes for a vCPU caught in a disallowed AArch32 mode
Date: Tue,  8 Dec 2026 08:46:14 +0000
Message-ID: <20261208084618.2006915-1-fuad.tabba@linux.dev>
X-Mailer: git-send-email 2.47.3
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

Hi folks,

Changes since v1 [1]:
  - Kill the VM if a guest enters AArch32 when it isn't allowed. (Marc)
  - New patches to kill a protected VM in that case as well.

If a guest enters AArch32 when it isn't allowed, KVM lets the VMM
initialize the vCPU again. With NV, that can free the VNCR page that
the virtual timer still reads. This series kills the VM instead.

The series kills a protected VM in that case as well, which KVM doesn't
do today. For that, the host tests the VM's ID_AA64PFR0_EL1 for AArch32
at EL0. This also kills a non-protected VM if its VMM removed AArch32
from the register and the guest runs AArch32 code at EL0 anyway. Let me
know if you'd rather keep that guest running.

Tested on QEMU. When a protected guest drops to AArch32 EL0, KVM_RUN
fails once with -EINVAL, and with -EIO from then on. Under KASAN with
NV, v1's reproducer gets -EIO from the second KVM_ARM_VCPU_INIT and
KASAN doesn't report anything, also with only the first patch applied.

Based on Linux 7.4-rc3 (aebb727447640).

Cheers,
/fuad

[1] https://lore.kernel.org/all/20261130144438.3176276-1-fuad.tabba@linux.dev/

Fuad Tabba (4):
  KVM: arm64: Kill the VM if a guest enters AArch32 when it isn't
    allowed
  KVM: arm64: Remove AArch32 from the host's view of protected VMs
  KVM: arm64: Update the host's copy of a protected vCPU's mode on every
    exit
  KVM: arm64: Use the VM's ID_AA64PFR0_EL1 to check if AArch32 is
    allowed

 Documentation/arch/arm64/asymmetric-32bit.rst |  4 ++--
 arch/arm64/kvm/arm.c                          |  8 +++-----
 arch/arm64/kvm/hyp/nvhe/hyp-main.c            | 16 ++--------------
 arch/arm64/kvm/hyp/nvhe/switch.c              | 11 +++--------
 arch/arm64/kvm/sys_regs.c                     | 11 +++++++++++
 5 files changed, 21 insertions(+), 29 deletions(-)


base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.47.3

