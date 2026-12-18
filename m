Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797605701;
	b=GevmhZJkS0maZPNP94v5LS5QzeGjfcB4tOUPj8NY/SZuw5QE1hVgzhNAGPRfsOxTH6YS
	 NzsoUxloUPI3z4Dnth+tfUC/2nFKkoaw3SJQ1b5cbg07JLeSOX0gtK23BclFHakJmqUpm
	 CUNxHlD3tmjWqD2rDEf7p3auzB3691YLVLWXQWBcr6nUJ9FXboVqZnSEy+tl/4SMAQfhg
	 s1L0cVsss2vJecsuJEHCoZV0/1mz9Ji/F144EdMVfRAQpzEC40qio2sn22F0LQi7aZfTA
	 NXX5hC1aOCEVOmHXd0CHHYxhr5YaZXcnNdkCwDIxaIl7nCiYGZqiurynohCS6N5ip5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797605701;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-SA-Exim-Connect-IP:
	 X-SA-Exim-Rcpt-To:X-SA-Exim-Mail-From:X-SA-Exim-Scanned;
	bh=90jbBknrvi/zS9zoqY23+NXxmU/e86xe9mXV48w2sWs=;
	b=uEUNvUrgTb3ds2LKNbQbtDUWNSro/fyGsDRjZyH61SDy0XB2d2amoxzkSKGtLxuxU5CW
	 iGiJUyvzBn2kXvkrBXbUaMA173q9+EKQ/zTcMBWzEcoGBkVRYmja72fbIpIpE6vRX5eF8
	 Xer2jzLZDZdTXTzBRaJg42Pt8hbnQNcVZB7HAzi41wP06Kzhz9szsk3fUHTwEkW9s3QsD
	 LGDPltB55W68ihdfmAI4Ct55P7vPzwEt53bbg691WQ2h44VWfsRoe3NkV68ix0CSe07F6
	 3SETVLvmIW+SHc1xx8UIs9MGCgtMOCmY0hz4oVZVlGMoAdXk9mJfHgubSZiyuVaO8Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P+JiSeKq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CB7F606A33A;
	Fri, 18 Dec 2026 14:55:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P+JiSeKq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AEC611F000E7;
	Fri, 18 Dec 2026 14:55:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797605700;
	bh=90jbBknrvi/zS9zoqY23+NXxmU/e86xe9mXV48w2sWs=;
	h=From:To:Cc:Subject:Date;
	b=P+JiSeKqzjVEjqNi0zAbmppipLyy2uQt7jTqZrwMJ2ci+zJoBSLcJvJSibVW0VgRU
	 aRGZ69s573RwmRCxUAICGN0oHxXFi+A44ysbWojCbTT1bby7GQmM5z615772x6UA0b
	 cOG3xZHId9yaZxFvP7KBMZmfGpUyX+pcft7k8+Rwqq+moPeKjMFWwwERSfrrMpPRjG
	 ZfU4iDuSpd7uENxInmlGqESD855iARICKnGwHfaIPk0TA5FcWZjgBe+n/QW1/vbFYN
	 roRYgyWoPTj9HAWouRAF7AthXCjQqhG/v2Q8Fyi8Vef5TaNrslG3U1glek2acO2tZ2
	 PdNsI680BNuCQ==
Received: from sofa.misterjones.org ([185.219.108.64] helo=valley-girl.lan)
	by disco-boy.misterjones.org with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <maz@kernel.org>)
	id 1xeZMH-0000000DBAg-3ceC;
	Fri, 18 Dec 2026 14:54:57 +0000
From: Marc Zyngier <maz@kernel.org>
To: kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	kvm@vger.kernel.org
Cc: Steffen Eiden <seiden@linux.ibm.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Oliver Upton <oupton@kernel.org>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Sascha Bischoff <sascha.bischoff@arm.com>,
	Jia He <justin.he@arm.com>
Subject: [PATCH 0/8] KVM: arm64: vgic: Rework WFI entry/exit (and a bit more)
Date: Fri, 18 Dec 2026 14:54:46 +0000
Message-ID: <20261218145455.3631025-1-maz@kernel.org>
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
X-SA-Exim-Connect-IP: 185.219.108.64
X-SA-Exim-Rcpt-To: kvmarm@lists.linux.dev, linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, seiden@linux.ibm.com, joey.gouly@arm.com, suzuki.poulose@arm.com, oupton@kernel.org, yuzenghui@huawei.com, fuad.tabba@linux.dev, sascha.bischoff@arm.com, justin.he@arm.com
X-SA-Exim-Mail-From: maz@kernel.org
X-SA-Exim-Scanned: No (on disco-boy.misterjones.org); SAEximRunCond expanded to false

Justin reported a number of issues in [1], but neither me nor Sascha
were overly keen on the proposed changes. This series is our take on
the problems.

Patch #1 Moves the timer handling in the presence of GICv5 to behave
exactly like the rest of the herd, doing everything on load rather
than on put.

Patches #2-5 clean up the WFI handling so that it becomes
understandable, removing a bunch of pointless state tracking in the
process.

Patches #6-8 finally solve the bugs that Justin reported, allowing a
vcpu to wake-up from WFI when the GIC becomes enabled from *another*
vcpu (yeah, that's pretty niche). The nice part is that it uses a
common infrastructure for this purpose.

The overall result appears to be a bit cleaner, and deals with less
state (which I always find a desirable outcome).

Justin, I used your proposed test to verify the GICv4 behaviour, but
it isn't in a shape that would allow merging as is. I'd appreciate it
if you could rework it so that it is both self-contained and not
requiring root access.

Thanks,

	M.

[1] https://lore.kernel.org/all/20261213100043.741587-1-justin.he@arm.com

Marc Zyngier (4):
  KVM: arm64: Disentangle vgic_{put,load}()'s handling of WFI
  KVM: arm64: vgic-v4: Drop custom tracking of residency
  KVM: arm64: vgic: use a common KVM_REQ_RELOAD_GIC request
  KVM: arm64: vgic-v3: Unblock WFI when enabling the distributor

Sascha Bischoff (4):
  KVM: arm64: Move timer PPI unmasking to GICv3 load on GICv5 hosts
  KVM: arm64: vgic-v5: Drop the vPE resident shadow state
  KVM: arm64: Use KVM_REQ_UNBLOCK as WFI exit method
  KVM: arm64: vgic-v5: Unblock WFI when enabling the IRS

 arch/arm64/include/asm/kvm_host.h  |  3 +-
 arch/arm64/kvm/arch_timer.c        | 36 ++++++++++++++-------
 arch/arm64/kvm/arm.c               | 40 +++++++++++------------
 arch/arm64/kvm/hyp/vgic-v5-sr.c    | 10 +-----
 arch/arm64/kvm/vgic/vgic-irs-v5.c  |  4 +--
 arch/arm64/kvm/vgic/vgic-mmio-v3.c |  2 +-
 arch/arm64/kvm/vgic/vgic-v4.c      |  7 ++--
 arch/arm64/kvm/vgic/vgic-v5.c      | 18 ++---------
 arch/arm64/kvm/vgic/vgic.c         | 51 ++++++++++++++++++++++++++++--
 arch/arm64/kvm/vgic/vgic.h         |  7 ++++
 drivers/irqchip/irq-gic-v4.c       | 15 ++-------
 include/kvm/arm_vgic.h             |  3 --
 include/linux/irqchip/arm-gic-v4.h |  2 --
 include/linux/irqchip/arm-gic-v5.h |  1 -
 14 files changed, 110 insertions(+), 89 deletions(-)

-- 
2.47.3

