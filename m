Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796467292;
	b=sbIW7eSgXMQVwZt3ycYhNvypHBCCFk0+z/Td4zAT6jhDMY+2mVEobdqFQaJT0rBwmHdL
	 nEFir/dLaRIM+cKdqrQ/G9gLd2pVrtT82rgZ3buI9uC6lpGmFCj4LlXnSeQol9cpy4Ph7
	 SGZi+GRtKb1E1Mr4s16uN09Jbcf5Juy8aTwsLonyDDDbd7GVK7r8QhcRJPISy0QpCR960
	 1t5AwGg1hQqCZecjO7xk1E7CoTMLosmF9VK7/2tHneFqXHbDzOylZQ7CBA2ipmni6oj3u
	 cxZDWM+c00zOurWlxE8c3VcAJHaeQFV+l5ffahaZJzT+a420qeVwHl/gk+TNZA6MgKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796467292;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-SA-Exim-Connect-IP:
	 X-SA-Exim-Rcpt-To:X-SA-Exim-Mail-From:X-SA-Exim-Scanned;
	bh=BJp4UEwBul2JOLvk2/8AQbOaeEt7G4Wy5csd1sgtuTw=;
	b=nknRjnSDwhNNueh4TOgUEvWCk/Rp34iFdKBxgwYM39kKxw9/vvMTj9egDyDywYErFejE
	 1JAA66DX6grvDqldOO2+V8ogf53+KNQukwQrmtEyeG6lCYKpw4oulRjm9nLtfmj1yImSG
	 1YVwrheGGMr2Tv6ZvjKlje2zblBVO9R9m8aczDdrB4apgMyPps1FfA8Zg4r1VZXQ7kRLD
	 pxriWaNSglQf6O7LqY4o7GkubeHsxktqjtrnqnkuNdy3fLyzB/t6zQ3asEwlHir4RC8dP
	 I/RVy4838LgD/+nRjZIGOM7eH+7b148gVZG0KuXjtI6BunvtIa7OY6qSfvRndzG4vWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="S/tCF2Wj";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5354F606A68D;
	Sat,  5 Dec 2026 10:41:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S/tCF2Wj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D4041F00A1E;
	Sat,  5 Dec 2026 10:41:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796467292;
	bh=BJp4UEwBul2JOLvk2/8AQbOaeEt7G4Wy5csd1sgtuTw=;
	h=From:To:Cc:Subject:Date;
	b=S/tCF2Wju/oZ5w22rkqz1Putdyg041wqDYq1ZW0j+nIEH5yErmjYkMORD3EkFSKfG
	 MxH1tpl3hEsJbpXDJGvUvKszjT8RiDe535bmQhGtaGht4by5/3MkteTItPQNuPZ9qY
	 tEFvGhipIfgZQOgw8IkLtd0jFK3cywe/gsl/bBAJk94xMUGnxn3Jl82f3Uyz5KmNS1
	 AGJBPeLZa/RMGQj05zEn4D4Mrk6dgUTnbO9HB5gUlhXWNpxOfzWcmYy3eFSPfu4/iv
	 Nhz/zzPYtRHJsaGmktVqvIaTPPv/suPLurp1TXSmCjo1ORNtkNUOANLOaRg9SuIIir
	 SpIgBHmSKKSMQ==
Received: from sofa.misterjones.org ([185.219.108.64] helo=valley-girl.lan)
	by disco-boy.misterjones.org with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <maz@kernel.org>)
	id 1xZnCs-00000007USd-1qaM;
	Sat, 05 Dec 2026 10:41:30 +0000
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
Subject: [PATCH 6.18.y 0/5] KVM/arm64 stable fixes
Date: Sat,  5 Dec 2026 10:41:22 +0000
Message-ID: <20261205104127.1431965-1-maz@kernel.org>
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

 arch/arm64/kvm/vgic/vgic-its.c   |  17 ++-
 arch/arm64/kvm/vgic/vgic.c       | 171 +++++++++++++++----------------
 drivers/irqchip/irq-gic-v3-its.c |   3 +-
 3 files changed, 103 insertions(+), 88 deletions(-)

-- 
2.47.3

