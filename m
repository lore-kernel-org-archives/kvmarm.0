Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797036190;
	b=ZQM22o4ETx4fO/2UffaIOiTuewI6fD5idoL8qkHObVQvc/4tSmvxqsiREG3M70gTyBm/
	 5xkHt9VqQU+nwv902i/Q49BhnDdiVXo2oMCusKNB8451IhtHzOFbe8sHFc1fNYdK/rrA8
	 mSX0j915YZ1IWhmX1lRTZB7oBmlrNLf4VwoTNc4N/sDMvnS7kI4K8gPzSmi9P5p4Bcio2
	 OIpeRaGVlPD7BHrfh9K+yqWAhLRTlVKM7AlOXTZNdmhuHbBJ/K+UKMaXrDFuBmmXW84MO
	 13M2OO7mKBvPNDe0RgcweZSNNasY4E2nSPDNdBy6a/zxV8ZJfFvGDoZkKKLETCoktrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797036190;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=yayUl7dLGynyzDwLr7C++oUu3s/+PwvRtTk+Qk6dtbI=;
	b=du2nke6HdOI36yOT9CnZiv4XROQ6vaMNu4E5Av1yIaBhVhmCBX18ncrdSdO7YIXE3/t2
	 FdhHMdVKYhlGnA/pIDfWT9euKybqJsDjSEnoCUoG/xMfwEgt+W1UDxg5mFnuKIaOowljz
	 xh6JRFfROMH73tgxD8/mxbRFzAMBTbO/JUHKgO67VDte2v4lSGCdLiwyAOyuqha/TBGyD
	 XnofehdgVfCqdvaXOdLkfHx7l9rsIs9LMFlnFnNc4KMfvjAvlKalWxhyRIBU+EqgucKfT
	 5rOUETcZpd8lw4JPnvk3PLUgjtm7sMJGF9n1U4hmunPl1lRh6HWO0D8CF32q+RceZbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=tDfa+8OR;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 549B7606A31D;
	Sat, 12 Dec 2026 00:43:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 549B7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=tDfa+8OR
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id A9B8A1476;
	Fri, 11 Dec 2026 16:43:05 -0800 (PST)
Received: from entos-yitian-01.Arm.com (unknown [10.168.196.233])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 9AB203F86F;
	Fri, 11 Dec 2026 16:43:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797036188; bh=rgnBmKIewv0ObbQ0gd+1NhA9b6VEcf+YK7WeZp8MRvQ=;
	h=From:To:Cc:Subject:Date:From;
	b=tDfa+8ORlFvCMB842hbVlbtXI6FZluL7MIvIje6wBfl1TFHjukh3uWUUj2haxh6Ov
	 sYF6TQdzhYd1QdR95ggktGOavMklLPgODfTcqCLQRYNrBbpOv0P2/gNRzdLCJ5uiTT
	 wdEY+Bpwufegv9z8WfaGR1wWVWRwyo6sF2eszW94=
From: Jia He <justin.he@arm.com>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>
Cc: nd@arm.com,
	Jia He <justin.he@arm.com>,
	Sascha Bischoff <sascha.bischoff@arm.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev
Subject: [PATCH v2 0/2] KVM: arm64: gic-v5: Fix irq_desc locks taken under the runqueue lock
Date: Sat, 12 Dec 2026 00:42:48 +0000
Message-Id: <20261212004250.1405546-1-justin.he@arm.com>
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

On GICv5, lockdep reports a false dependency between the host timer
IRQs and the runqueue lock. A separate issue can deadlock the host
when a vCPU migrates during WFI and its doorbell IRQ is threaded.
The timer fix applies from v7.1 and the doorbell fix from v7.4.

Tested on v7.4-rc5 with PROVE_LOCKING on the Arm GICv5 FVP (Base RevC
AEMvA 11.31.28, 8 CPUs, VHE). The vgic_v5 selftest and WFI migration
test passed on non-RT and PREEMPT_RT. The non-RT run used an affinity
notifier on the UART IRQ. The RT run also needed IRQF_NO_THREAD on
GICv5 IPIs.

Changes since v1:
- Move the timer lock class keys into kvm_irq_init().
- Skip the vPE load during WFI so sched-out leaves the doorbell alone
  (Sashiko).
- Rebase onto v7.4-rc6.

v1: https://lore.kernel.org/all/20261116071304.2037895-1-justin.he@arm.com/

Jia He (2):
  KVM: arm64: Give the host timer interrupts a separate lockdep class
  KVM: arm64: gic-v5: Don't make the vPE resident while in WFI

 arch/arm64/kvm/arch_timer.c   | 6 ++++++
 arch/arm64/kvm/vgic/vgic-v5.c | 9 ++-------
 2 files changed, 8 insertions(+), 7 deletions(-)


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.34.1

