Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796467305;
	b=sTNtGylqxTrrolA5Gbx/fNadopGERL0rce1TDFw8AtJlSrVQctbt9SFFtAFrT2E1L/+P
	 0T6BMag4M0R+UOJtujHBuH1OmfxNeBlG/8t4kvmlY38aqyqt2rPiD5zeKFbVXPk9VoTRC
	 C7ymivRyuwbOK3Qr+5Lu6QQYt/msf5U06MBBCama94TLXf6ke7bsc+7N22rtCeoBKylt/
	 15W0ObmoelR5yACRDB6uk7BDZfNoPIqo2yoPvHMphxUdUrGyv2YTBuiuxuZeExLQgrdUG
	 fPW8WMskVf2dYo49mBx/ozOlnGSI5el2EOhraBMVSHhz87tf8VTVmQdW/OlYkUjZJtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796467305;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-SA-Exim-Connect-IP:X-SA-Exim-Rcpt-To:
	 X-SA-Exim-Mail-From:X-SA-Exim-Scanned;
	bh=XfUg2XQHlwu/HEeVsbgZ4bt5kaCOy6SNCYXWH+KQg3I=;
	b=uDgKxkzA7jO3UWBHSLoIfgtmNrtwxSz7e6lf1tZST6ABOrKG3XaHXMMQOBJ6HBbIZt+u
	 +kYyFIOZFhxwdwc+F1XxuTL4JLVGUEjU7gaC3VxEsP64HamSYv/Q35JWISKYOhHRAkvmW
	 k0MA7yfXCHL+fMMbIjJYQp/tYgeDYuxGKTvYjOSDTfHAI1cPeM9zX5F6OJDMwTDUyz0C8
	 FZ6NPoF9Ep9o8M+ZrqLv+tkHpUhQRnGSJCIxt8+0a/QxZtu8cpwlaYmy8cFf4x10wqhef
	 NhkBL+U2pYG02s38AGpsL4mWG68sikPZHGGy1/i/iABOf3qq1dUO1gv5NrP/v/ABlxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aP+Qhf3b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A6E8606A69E;
	Sat,  5 Dec 2026 10:41:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aP+Qhf3b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 322E31F00A1C;
	Sat,  5 Dec 2026 10:41:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796467305;
	bh=XfUg2XQHlwu/HEeVsbgZ4bt5kaCOy6SNCYXWH+KQg3I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aP+Qhf3bX5HN7jvLY59QhLAOgLyubaaNB6RhyApdIQisuOyvA+iFxvFurGZ4q2qrC
	 xE84HTUdlAWF/79LwU2r41lOR1U1wiJ1RzxosG/HS9STLSg1LWbVclfOUOwqBkOMDh
	 FMMTVM3NDdUgM1RkJVieCfc7IrkQrSpm9d6qTs0DIL/C1Mo9fOsCyeVJnhX2U7/QBY
	 CV8W6pGtDL3o6bVh11x1ahFwLKThJzqfRt06cB9Fopc9rY6/6+iU9zn+4Rxc+7ai/a
	 8Wd6fen44u1H6ZRuXabByN3rOoKNO4Dt7bsO0E/1nrz0c1K9ZVQkL6fUDFBzH0UTnd
	 WY9/1kp7kmCXA==
Received: from sofa.misterjones.org ([185.219.108.64] helo=valley-girl.lan)
	by disco-boy.misterjones.org with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <maz@kernel.org>)
	id 1xZnD5-00000007UWT-262L;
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
	stable@vger.kernel.org,
	Catalin Marinas <catalin.marinas@arm.com>
Subject: [PATCH 6.6.y 1/5] KVM: arm64: vgic-its: Stop the VM when handling MOVALL
Date: Sat,  5 Dec 2026 10:41:34 +0000
Message-ID: <20261205104138.1432063-2-maz@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261205104138.1432063-1-maz@kernel.org>
References: <20261205104138.1432063-1-maz@kernel.org>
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
X-SA-Exim-Rcpt-To: kvmarm@lists.linux.dev, kvm@vger.kernel.org, linux-arm-kernel@lists.infradead.org, seiden@linux.ibm.com, joey.gouly@arm.com, suzuki.poulose@arm.com, oupton@kernel.org, yuzenghui@huawei.com, fuad.tabba@linux.dev, pbonzini@redhat.com, stable@vger.kernel.org, catalin.marinas@arm.com
X-SA-Exim-Mail-From: maz@kernel.org
X-SA-Exim-Scanned: No (on disco-boy.misterjones.org); SAEximRunCond expanded to false

commit b31bce255a009b17c26bcada1f23c15ebc3fbff1 upstream.

MOVALL is a royal pain, as it requires us to iterate over all the LPIs
and move them around if they are on the correct source vcpu, and
requiring locking for each of them.

This locking can result in contention for vcpus that enter and exit
the guest, and hinders forward progress. In order to make sure such
process is not contended, just stop the VM altogether.

Nobody in their right mind uses MOVALL anyway, as this is a rather
braindead aspect of the GICv3 architecture.

Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>
Tested-by: Fuad Tabba <fuad.tabba@linux.dev>
Link: https://patch.msgid.link/20261015100539.1011760-8-maz@kernel.org
Signed-off-by: Marc Zyngier <maz@kernel.org>
[catalin.marinas@arm.com: adjust to the vgic_copy_lpi_list() based loop]
Signed-off-by: Catalin Marinas <catalin.marinas@arm.com>
Signed-off-by: Marc Zyngier <maz@kernel.org>
---
 arch/arm64/kvm/vgic/vgic-its.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/arch/arm64/kvm/vgic/vgic-its.c b/arch/arm64/kvm/vgic/vgic-its.c
index 2b393e2082c84..6334c41dbadaa 100644
--- a/arch/arm64/kvm/vgic/vgic-its.c
+++ b/arch/arm64/kvm/vgic/vgic-its.c
@@ -1494,6 +1494,15 @@ static int vgic_its_cmd_handle_movall(struct kvm *kvm, struct vgic_its *its,
 	if (irq_count < 0)
 		return irq_count;
 
+	/*
+	 * Bulk operations such as MOVALL are a pain, as they can clash
+	 * badly locking-wise with other vcpus entering and exiting the
+	 * guest, should they be affected by it. Stopping the guest is a
+	 * safer bet to ensure uncontended access and ultimately forward
+	 * progress. Yeah...
+	 */
+	kvm_arm_halt_guest(kvm);
+
 	for (i = 0; i < irq_count; i++) {
 		irq = vgic_get_irq(kvm, NULL, intids[i]);
 		if (!irq)
@@ -1506,6 +1515,8 @@ static int vgic_its_cmd_handle_movall(struct kvm *kvm, struct vgic_its *its,
 
 	vgic_its_invalidate_cache(kvm);
 
+	kvm_arm_resume_guest(kvm);
+
 	kfree(intids);
 	return 0;
 }
-- 
2.47.3

