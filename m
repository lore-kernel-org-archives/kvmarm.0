Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156274;
	b=ZFj8k5xco/YXqrgDJytvKe7qy3lZAdtNnbfPV/zIB3MOKliOCZ8V1FckIAD/C24e9oKz
	 zj7nYdo8V/9kk3r6T1UtKaLep2FqEJdZb0QjuhYQeIbEsx4jEHQxaobaUoccZkANkaMwR
	 h8/G7bC64JYGRU3CfJSvjm6ye18KiAcH+flOFmRRVZ5/MehEYrq8cL8AdHjP6zZXFGyE3
	 Vb3RZH3mEBoxV2cBHtv3QdLt7UtstlEwKnGtPSVc8Pzm0g8x968Lk7PsrYjp+azjcotlc
	 aR918GTTjpul4Sed421+fwfWkVq2d57rcdX/F0L/WMQBUZfoEhPEF9KfiiXA9Il4wSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156274;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=E6REo5YsUT63dv+5pxI99eI4gWyM1P7V9nI5/EDYWfE=;
	b=1Cki1l5Fq01Dp7JK/avGPczHt4DwU8rFQD2LunTTrDRBHJdr5J9BJpkGOInCcrDyy7Ns
	 zO97QRVO0fK4CKNOwnUiRsMMjU17N0tXkLCvPvzKI02sdoHZBpR8D/J1MIkw8hlOk9dIq
	 M0SQ2rQCraZS1FM5GAxk/jMM5B/HRgQ1MKs9m6d2q3DTiAeOhBuvUF4o0rQKzRv8beEuW
	 2eTgM66neNgaMGZiGlyvfo8fD4ywPsURYnM6lRmwXQs3vlMaOvZzqAFJ6ZNZNXAY5rwCA
	 vvD/8YgvTMJWuyhSsi4PQHmC4XBhTwqbYAU5UeGS4UvlUdrignyUVwItTSKJI0kfU4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="iOuM/uyS";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8153360A2629;
	Sun, 13 Dec 2026 10:04:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8153360A2629
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=iOuM/uyS
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 3D16814BF;
	Sun, 13 Dec 2026 02:04:24 -0800 (PST)
Received: from entos-yitian-01.Arm.com (unknown [10.168.196.233])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 4A8DC3F7B4;
	Sun, 13 Dec 2026 02:04:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797156266; bh=XGcrmFtFiOTv09MoFgz3XWuRSaBW/Q0xwH1R3jIh9AE=;
	h=From:To:Cc:Subject:Date:From;
	b=iOuM/uyS7w7dpqKtQm2fbIYzE9o6hQ/T2sb1pI4p4XiiUC9nrpTuXWSRk94MQdr1m
	 cNSZ85L80xvbC+G7rHjkIwI+66CA8DsWWskNherbCuyBav3UQZuwKLzDN5OefUzrCb
	 RWPP3fwfmJSSanYMSE5dHPQk2sFWqBlGnwCSWcGE=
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
Subject: [PATCH v3 0/3] KVM: arm64: Fix GICv5 timer lockdep and WFI doorbell handling
Date: Sun, 13 Dec 2026 10:00:40 +0000
Message-Id: <20261213100043.741587-1-justin.he@arm.com>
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

The host timer PPIs share a lockdep class with device IRQs. Give them
a separate class. GICv5 also needs to preserve doorbell requests while
a vCPU is in WFI and pick up IRS enable changes while it sleeps.

With WFI trapping forced on the Arm GICv5 FVP, v2 missed the SPI
wakeup in all five runs. With this series all five passed. The WFI
migration test recorded no doorbell affinity changes from sched-out.

Changes since v2:
- Handle IRS reloads during WFI before changing vgic_v5_load().
  The timer and vPE residency patches are unchanged.

v2: https://lore.kernel.org/all/20261212004250.1405546-1-justin.he@arm.com/

Jia He (3):
  KVM: arm64: Give the host timer interrupts a separate lockdep class
  KVM: arm64: gic-v5: Leave WFI on an IRS reload request
  KVM: arm64: gic-v5: Don't make the vPE resident while in WFI

 arch/arm64/kvm/arch_timer.c   | 6 ++++++
 arch/arm64/kvm/arm.c          | 4 ++++
 arch/arm64/kvm/vgic/vgic-v5.c | 9 ++-------
 3 files changed, 12 insertions(+), 7 deletions(-)


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.34.1

