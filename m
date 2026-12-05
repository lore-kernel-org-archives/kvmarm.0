Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796467305;
	b=188lbtUltvREP0DrN8FScOp0nXNXXc2S98LKF+pMD0z8i3Qpxlq5yrYY3KJDrwzblb5I
	 HAeHSuRyZ97YvmcHIx1Broe5hJH9PjfEGAPQ/AiF8XGvsUpI8qZ6gZVxMT7YddsJl3vP0
	 VAbQOgJT3+/y6VytXNHnxrw5d28FH7yD0DOW7Y/2ElFUcXu3FUQib57zBvFN9UVBHacdm
	 jkEVE9GB1Db5bWaswMq5ZkwMA6s6PYIUi96QARDX1NhrWqjEcof8vVS5UfqVqzEIDDAJ9
	 HORKpjtOHUjtl83rVgBet660blqTDABfI+fYPhK+nODGKyPHbZCRXr/PCIOv7iD3ajQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796467305;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-SA-Exim-Connect-IP:
	 X-SA-Exim-Rcpt-To:X-SA-Exim-Mail-From:X-SA-Exim-Scanned;
	bh=pZGgMVnIJ+Pgh4zV9SZpRnoecgGOzFOQCCbTB+aHhco=;
	b=JiVHjtMcsIJuJcW/hA1uxp3+qaYiMI9GmDb2oKsI051obcdtk8CAKJSfl8c2LAxieNk5
	 0mJiOw3CMYYidqXRuZHCubOjehMvl88wXlyuZ3Kpxii9y2jOenSkTkJ0pjcsR0+mvl5aX
	 cBxJ7Iv8cprE1ITX/H3ygeuJl49hBbobbEe2BgO2Na+QwtGFZbfy6w5R7jVMJbAvd+IDP
	 zyvK4pLWOi4s6NHV8E7ThwPYYa1xPy+jISjLdNiS+p+dgppT29VzhYnRSd8fuOh418+5s
	 zoG+g1AYBDYkRY3cz/up7Hg8cnixvR+qm6KsUnAuNAF12bp+oE80anEj12SY+D+xHRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YzbNRJvx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11AB7606A682;
	Sat,  5 Dec 2026 10:41:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YzbNRJvx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E0F381F00A12;
	Sat,  5 Dec 2026 10:41:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796467304;
	bh=pZGgMVnIJ+Pgh4zV9SZpRnoecgGOzFOQCCbTB+aHhco=;
	h=From:To:Cc:Subject:Date;
	b=YzbNRJvxPBA47cDI0wQ2yfCMalzSi3RDwgUbuQP+eQdeww8TlFLBXbPybufj6GIF3
	 HDSsF1S+m2cqBV6Q1ztgC3me16IqtcYjYgLroPZm58oF+HwHs8au38SjB94Xknu2k6
	 dDIfng5o+DR9pk9NbVLaCkObHiCNOPAlumUacjRgAOEKoc8oML48c8KcIqaJDi4JUl
	 E5bLCSWHhzsNmbG17YE5V9SaWUvvm5+WlwYIZcyXjY5vljBbJHdB5KMOZmoYv/uhRj
	 bEFKy1FGNJBqn0IHVF0K/Syo1w1QcA9qVVglyjARqsRhdZlwUELWcjbq63z8ZU2Bjc
	 Pv+fAbc8IE+dw==
Received: from sofa.misterjones.org ([185.219.108.64] helo=valley-girl.lan)
	by disco-boy.misterjones.org with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <maz@kernel.org>)
	id 1xZnD5-00000007UWT-1AI2;
	Sat, 05 Dec 2026 10:41:43 +0000
From: Marc Zyngier <maz@kernel.org>
To: kvmarm@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: Steffen Eiden <seiden@linux.ibm.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Oliver Upton <oupton@kernel.org>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Paolo Bonzini <pbonzini@redhat.com>,
	stable@vger.kernel.org
Subject: [PATCH 6.6.y 0/5] KVM/arm64 stable fixes
Date: Sat,  5 Dec 2026 10:41:33 +0000
Message-ID: <20261205104138.1432063-1-maz@kernel.org>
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
X-SA-Exim-Rcpt-To: kvmarm@lists.linux.dev, kvm@vger.kernel.org, linux-arm-kernel@lists.infradead.org, seiden@linux.ibm.com, joey.gouly@arm.com, suzuki.poulose@arm.com, oupton@kernel.org, yuzenghui@huawei.com, fuad.tabba@linux.dev, pbonzini@redhat.com, stable@vger.kernel.org
X-SA-Exim-Mail-From: maz@kernel.org
X-SA-Exim-Scanned: No (on disco-boy.misterjones.org); SAEximRunCond expanded to false

    - Make the ITS MOVALL command a full synchronisation point for the
      whole VM, stopping it so that the command can execute withough
      having to fight for locks.

    - Bound PINTID during ITE table restore, avoiding the possibility
      that the guest plants an out-of-range LPI INTID in its own
      in-memory ITS tables prior to restore.

    - Do not blindly trust the vINTID field coming from KVM, and
      reject anything that is out of the boundaries that the hardware
      ITS is configured to support.

    - Add signal_pending checks to the scan_its_table() loop; device
      table entries with num_eventid_bits = 16 (or 65536 EventIDs per
      device) are valid but takes a long time to restore.

    - Remove quadratic complexity from the algorithm used to prune
      IRQs sitting in the AP list has a quadratic complexity, and
      simplify the locking while at that.

Marc Zyngier (3):
  KVM: arm64: vgic-its: Stop the VM when handling MOVALL
  irqchip/gic-v4: Contain VMAPTI vINTID to the expected boundaries
  KVM: arm64: vgic: Linearise AP list pruning process

Raghavendra Rao Ananta (2):
  KVM: arm64: vgic-its: Bound PINTID during ITE table restore
  KVM: arm64: vgic-its: Add signal checks in scan_its_table()

 arch/arm64/kvm/vgic/vgic-its.c   |  19 +++-
 arch/arm64/kvm/vgic/vgic.c       | 170 ++++++++++++++++---------------
 drivers/irqchip/irq-gic-v3-its.c |   3 +-
 3 files changed, 107 insertions(+), 85 deletions(-)

-- 
2.47.3

