Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796467293;
	b=GGfgYNua7oQTb5AAUT6cbVuTVTATPaRs0cJeWhBHPo7wgPd+GhqYoEabuWDBTOdENehi
	 ynhW4jpZHRn7pvrQ564eJF4M69YbiEXdWagwwhUJf80VjIuSwsouC8QaIQqytdmQYVBGm
	 E/GlZVVB7WYoA0B5hl1OSuWurZE6RCOCbS9YG8EQUJsEktS8Xt7BFmQYUvX4hc/IHrD2W
	 2mfUNbMGqPwzUvL7YLxS5g1rI6gMWQDmmfYhr6fsx/XgOem89ZOjThglWGf4jmBTDj73u
	 Upy+BLgbH8l/8j8FBBp1LPcwaM+hJdBtIvh0R5bfRVgHxwvCZF8RzqFddekLcfFmC5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796467293;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-SA-Exim-Connect-IP:X-SA-Exim-Rcpt-To:
	 X-SA-Exim-Mail-From:X-SA-Exim-Scanned;
	bh=V/DKXsqN6HaYhvLvoBkCIY4oQhZXN8qh13L4ejFRHyg=;
	b=KV6F/Sq8/qIkdHokliG3PO9TlmQIfbuziQpSrhLp4f6DHDAP/McI6o+9b8d8OG4DnXk3
	 iVdpO2FrUx7YC0nZ8eQtcHRaQI1nmqF/5ST+SIDkdfdh/UN128srFaPead5B3XjLEELfp
	 Ao+q21xdgJfeQ25WGJD6x8Ypig9lWnUPNsHpIA6bZG3wsUtfb/V7bAletq8Xz2Aq/Go7J
	 44cbZhJgWRzj6KlncPY/fiDC4OxHL9hXDBfjxxoEQT/s93SdZOL3cv3SpDUD64aHDu3vd
	 aEaHGze4ZZeVIAxoIksxg2Hn/3TQ2budFd5NZSLyw8ADpuJc65Hhx7TxrnpX1z6jHnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KEsg1cyF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 505F8606A683;
	Sat,  5 Dec 2026 10:41:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KEsg1cyF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D2661F00A1E;
	Sat,  5 Dec 2026 10:41:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796467293;
	bh=V/DKXsqN6HaYhvLvoBkCIY4oQhZXN8qh13L4ejFRHyg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KEsg1cyFS08btrLnFoMXK7vfB1nZNb0MkhWUHosqVxE4+MUrkWKSNnlN6mXGYzKuT
	 woMjAeomEDG6T1lORxDRBYmHfKb7tyIXk+8yuXcJcf8Jp90L9N7ZurHqpFemDqm2/Y
	 D5jXYRI/WTCCxa8X51DHE2AH1ddCLn9a01VY5xv3dWHVmpeeHlghuwIoK/XAKd31p8
	 QOvzgLUQYwPU21rNHrQRobeXsJUvyobJFKNPeroBR5mlU38p3fSoTQU3dpL+L4044O
	 f7URsUeJaSOIaALFUhcr4vRbzT62x2i6HCmia+NzaFkKPbvSnyxrfuI6tesnpR1wKz
	 hc0QFSmsj1nIA==
Received: from sofa.misterjones.org ([185.219.108.64] helo=valley-girl.lan)
	by disco-boy.misterjones.org with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <maz@kernel.org>)
	id 1xZnCt-00000007USd-1zR5;
	Sat, 05 Dec 2026 10:41:31 +0000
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
	stable@vger.kernel.org,
	Raghavendra Rao Ananta <rananta@google.com>,
	Stefan Teodorescu <fane@google.com>,
	Damiano Melotti <melotti@google.com>
Subject: [PATCH 6.18.y 4/5] KVM: arm64: vgic-its: Add signal checks in scan_its_table()
Date: Sat,  5 Dec 2026 10:41:26 +0000
Message-ID: <20261205104127.1431965-5-maz@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261205104127.1431965-1-maz@kernel.org>
References: <20261205104127.1431965-1-maz@kernel.org>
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
X-SA-Exim-Rcpt-To: kvmarm@lists.linux.dev, kvm@vger.kernel.org, linux-arm-kernel@lists.infradead.org, seiden@linux.ibm.com, joey.gouly@arm.com, suzuki.poulose@arm.com, oupton@kernel.org, yuzenghui@huawei.com, fuad.tabba@linux.dev, pbonzini@redhat.com, stable@vger.kernel.org, rananta@google.com, fane@google.com, melotti@google.com
X-SA-Exim-Mail-From: maz@kernel.org
X-SA-Exim-Scanned: No (on disco-boy.misterjones.org); SAEximRunCond expanded to false

From: Raghavendra Rao Ananta <rananta@google.com>

commit 0403edd7fc1c8d1263e179e85d0e987dcc838193 upstream.

During ITS table restore (KVM_DEV_ARM_ITS_RESTORE_TABLES), scan_its_table()
walks guest RAM to restore Device Table Entries (DTEs) and Interrupt
Translation Tables (ITTs) while holding kvm->lock, all vCPU mutexes,
kvm->arch.config_lock, and its->its_lock.

Because a guest can plant valid DTEs with num_eventid_bits = 16 (size = 15,
or 65,536 EventIDs per device) pointing to zeroed/sparse ITT memory
(!lpi_id), vgic_its_restore_ite() returns +1 for each unmapped entry. This
forces scan_its_table() to scan up to 65,536 entries per device (up to
4.30B reads for a 1-level flat table or 21.48B reads for a 2-level indirect
table).

Because scan_its_table() lacks signal checks, executing
KVM_DEV_ARM_ITS_RESTORE_TABLES monopolizes the host CPU in kernel
space for tens to hundreds of seconds.

Fix this by checking signal_pending(current) at the start of the
scan_its_table() loop to allow immediate cancellation (-EINTR) if a VMM
timeout or termination signal arrives.

Fixes: 920a7a8fa92a ("KVM: arm64: vgic-its: Add infrastructure for table lookup")
Reported-by: Stefan Teodorescu <fane@google.com>
Cc: stable@vger.kernel.org
Signed-off-by: Raghavendra Rao Ananta <rananta@google.com>
Signed-off-by: Damiano Melotti <melotti@google.com>
Signed-off-by: Marc Zyngier <maz@kernel.org>
---
 arch/arm64/kvm/vgic/vgic-its.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm64/kvm/vgic/vgic-its.c b/arch/arm64/kvm/vgic/vgic-its.c
index 451acdc0b356d..abf4568bff4e6 100644
--- a/arch/arm64/kvm/vgic/vgic-its.c
+++ b/arch/arm64/kvm/vgic/vgic-its.c
@@ -2135,6 +2135,9 @@ static int scan_its_table(struct vgic_its *its, gpa_t base, int size, u32 esz,
 		int next_offset;
 		size_t byte_offset;
 
+		if (signal_pending(current))
+			return -EINTR;
+
 		ret = kvm_read_guest_lock(kvm, gpa, entry, esz);
 		if (ret)
 			return ret;
-- 
2.47.3

