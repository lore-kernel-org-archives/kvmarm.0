Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796467288;
	b=RJKMBu0uccqY2cmPs3QIz/Wkl4LEzC+G3xN7r1fDER6dj76w53kGWj5I7cP72vmLjtlb
	 DY8jTFPPIZFXTBuIQtOq5brmUwODKE2fIWV+HIT5TlgRNx+5Zi+MzRlB4joQSaBp1us4e
	 /2vk39JVJgLguQRSJL2lsKPlzotXdi7jH8dHpfPyHKh7rjwib+rvmM0OuT5ee45gQciLh
	 eYSFD98AwoKBLImfJvjb3AIRpLKndHmb1fOqtZEDE+ebKyp4ERYQrHlABze/wYycoUOnh
	 CzR09S1dmZd5RdeHSJboap50rSK06XX/6Euh7EqAD2g29Q31c/QAOk/p7uydSkCFmrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796467288;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-SA-Exim-Connect-IP:X-SA-Exim-Rcpt-To:
	 X-SA-Exim-Mail-From:X-SA-Exim-Scanned;
	bh=ijc4SV+H0bbn238jsXI1t9PhjRSvzSBuhcxHZu2Bwc0=;
	b=N2LTJPyoBdjhTxD0RKq5pRk0MJkYvOx2V7let5yd83V0HXrmv4Mr/tWaI91mzC6+dLiu
	 hsAyX1YjSf9QloekdARNi0oL/DiY3CExf1fTL1Xl4tTN8zaeCRIV/tyFKFuNMmjsN8+sy
	 12nmmyYzkR30txH8l2WPbkbOyDegWqaEGtOHAPcdDx/jfmrbMXhLFRbROM6OJP5upxrry
	 xkXptSvZFEsregzccyCzjU3450eKlvLM8ujIyN7rm4L3+G2fmuLprTc6bwITjAGy7w6W/
	 glwPKtb3c0/M3Esnuy7C/EILWGtS7hH8oFiV1loKspJBF0WzShMv4H3dGMobF0vP8rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GTLlFlZK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1A80606A687;
	Sat,  5 Dec 2026 10:41:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GTLlFlZK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D92F1F0092B;
	Sat,  5 Dec 2026 10:41:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796467288;
	bh=ijc4SV+H0bbn238jsXI1t9PhjRSvzSBuhcxHZu2Bwc0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GTLlFlZKBVtoX/SnsgaOn1KNlWdg64/CIs4JhObeW6BS/vAUxGnMU/Kv7NoFORW92
	 qwO6pUlvQDpTEH5NfWWmGXV7EMtPgMGPobEuMUmZSRZAMJfwHfyHMQ3diW4zcxpjk6
	 YGSREry8yGIZ6/NAqdLdpwhZOWYw+JSKy1ieqYnNoG4nl4979mX8M/e3tLI9//v6aK
	 AesDTwF5pyoaHdsdSs0+82aw14YNP7D48a7omIJArXKNNMfOP+EH93BAn/sp4JbSJ1
	 11M5Hdg91kkHdvB+xrTbrQyZMVtxiGAdKyTjGnnO3+ruNwnrC9D9MQ79/UXcwNB/Rh
	 Yq8CklvjZdaJA==
Received: from sofa.misterjones.org ([185.219.108.64] helo=valley-girl.lan)
	by disco-boy.misterjones.org with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <maz@kernel.org>)
	id 1xZnCo-00000007USJ-32ma;
	Sat, 05 Dec 2026 10:41:26 +0000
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
Subject: [PATCH 7.3.y 4/5] KVM: arm64: vgic-its: Add signal checks in scan_its_table()
Date: Sat,  5 Dec 2026 10:41:16 +0000
Message-ID: <20261205104117.1431915-5-maz@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261205104117.1431915-1-maz@kernel.org>
References: <20261205104117.1431915-1-maz@kernel.org>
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
index a88b924a8541a..547235b91b144 100644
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

