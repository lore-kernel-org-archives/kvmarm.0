Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796467288;
	b=bGDGpzyJgZR+RcFZ7uranyGEqIGkn6f5BZ0WsgKHioGdeu4kR3a78GmCxdSxDNvboPSg
	 Bpt/wQ92GlP2GX0xRP5b3x6BlcemoecRcSlZ/OuhSvBZuAEkLOVblXPyJpeeflT42/yVB
	 bpZUYKKqHv/4oDCMKXlmPozfJpkC4HrrlwJT2euW1yxeLtBrGg1rKKomlbaA+G45C4sjZ
	 gMFYWR/kdiEb1Vt9C5350F0AB4wIrWBZ+J0Z2Rj0T1SgaqQ6FNdfSofVI5LZ5oUcAjdrp
	 g+ju3JMjnx9VFSwjcMAovM8vs4do77CcJ1NZJal32FzSCLwsqWN1Vl355kOKWfFE3UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796467288;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-SA-Exim-Connect-IP:X-SA-Exim-Rcpt-To:
	 X-SA-Exim-Mail-From:X-SA-Exim-Scanned;
	bh=vWrYLBD6pGL+r87H3LlGSCXKUCG6VJDWOqO+l11etHY=;
	b=Bd/1ZvFQp4e9cx0X6cz7QAO2wJI1205qlNbmSuqVJ1yJhAqgj3AI2N4yX3fWx1e14Ntf
	 F2VXMxSAbMaKXGD/DunmfQocY7A7TX/eyS99t8Vq5z9zMIi0Y0ZyzD/qoGgsw/VW78ahQ
	 irqK12Rhh/m9D1/WjK3LEQn39ZNqGl2whcojdUCrX6t+rMYcdjhEhLU++Z8yZODuWujcE
	 PZHCg0vo27n3B+WjOh8jLRX7GdMIOm1iPfwM3+NPSuKXvSqBbMU76tkU8/WSRPz7dGMRC
	 AaeIWCeWpJVAvKBvcOsbyNwTmyeOVi1NA+fpr5oBXLx/TnSo3faFaE9nn/AoVUFyAWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bQyFDs7+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64062606A332;
	Sat,  5 Dec 2026 10:41:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bQyFDs7+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F33F1F00A11;
	Sat,  5 Dec 2026 10:41:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796467288;
	bh=vWrYLBD6pGL+r87H3LlGSCXKUCG6VJDWOqO+l11etHY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bQyFDs7+VlZhaBxmNxKQ+CDzX1h5eTLcAGrtLxwygsvpq1Rp8kC2qDFXZCkVLLdwc
	 n2HQnbzZcn0gzqi9qGsJkNSHs1wFMYnsuCbXTOefVZdXIH1ZZ2zNWDkVErOUykOVea
	 JFEDKJonSumcLf6CcAxYN/lVrIMzSaACoPvca/wSRFsUDOKqbnxa7+iHpkaHXmY1l2
	 K/l1lJlJIszgOmGtVyI9aneD+FVtIEtFHEt1F5hQWOWxIbbqjfHvJWwcj9r1eIqNTM
	 i92KzWZMv5geOzZjmMLWEHASZpiGyORlmRlsu0Prouz2FdILYuQ9wPIAddiUAA6eVU
	 LNbw98YKL/9LQ==
Received: from sofa.misterjones.org ([185.219.108.64] helo=valley-girl.lan)
	by disco-boy.misterjones.org with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <maz@kernel.org>)
	id 1xZnCo-00000007USJ-0oIa;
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
Subject: [PATCH 7.3.y 2/5] KVM: arm64: vgic-its: Bound PINTID during ITE table restore
Date: Sat,  5 Dec 2026 10:41:14 +0000
Message-ID: <20261205104117.1431915-3-maz@kernel.org>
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

commit 1e9b13ae786d3846a3722e88907e4f3b371c343f upstream.

During ITS table restore (KVM_DEV_ARM_ITS_RESTORE_TABLES), vgic_its_restore_ite()
validates only that the restored interrupt ID satisfies `lpi_id >= VGIC_MIN_LPI`
(8192) and fails to validate the upper bound against max_lpis_propbaser(propbaser).

Since the ITE PINTID field is 32-bit (bits 47:16), a guest can plant an
out-of-range LPI INTID in its own in-memory ITS tables prior to restore.
When direct MSI forwarding attaches (via kvm_vgic_v4_set_forwarding()), this
unchecked intid causes two severe consequences:

1. Out-of-Bounds Memory Write:
   In its_vlpi_map(), lpi_write_config() calculates the configuration byte
   target address as `page_address(map->vm->vprop_page) + hwirq - 8192`.
   Since vprop_page is a 64KB page-granular host allocation and hwirq is
   unbounded, this causes a 1-byte read-modify-write up to 4GB past the
   allocation into neighboring memory, with both the offset and written value
   controlled by the guest.

2. Hardware Command Queue Wedge (Host MSI/IRQ DoS):
   Immediately following the write, its_vlpi_map() issues a physical VMAPTI
   command with `virt_id = map->vintid`. Because virt_id exceeds the hardware's
   architected ID limits, the physical GICv4.1 ITS command queue halts on the
   malformed descriptor. The hardware read pointer becomes stuck, causing all
   subsequent ITS commands to time out and permanently breaking host-wide MSI
   handling until reboot:

     ITS cmd its_build_discard_cmd failed
     ITS queue timeout (24768 24481)
     ITS cmd its_build_mapd_cmd failed
     ITS queue timeout (24800 24481)
     ITS cmd its_build_vmapp_cmd failed

Fix this by validating the upper bound of lpi_id against max_lpis_propbaser()
in vgic_its_restore_ite(), mirroring the check in vgic_its_cmd_handle_mapi().

Fixes: eff484e0298d ("KVM: arm64: vgic-its: ITT save and restore")
Reported-by: Stefan Teodorescu <fane@google.com>
Cc: stable@vger.kernel.org
Signed-off-by: Raghavendra Rao Ananta <rananta@google.com>
Signed-off-by: Damiano Melotti <melotti@google.com>
Signed-off-by: Marc Zyngier <maz@kernel.org>
---
 arch/arm64/kvm/vgic/vgic-its.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/vgic/vgic-its.c b/arch/arm64/kvm/vgic/vgic-its.c
index 73d7aa700687d..a88b924a8541a 100644
--- a/arch/arm64/kvm/vgic/vgic-its.c
+++ b/arch/arm64/kvm/vgic/vgic-its.c
@@ -2212,7 +2212,8 @@ static int vgic_its_restore_ite(struct vgic_its *its, u32 event_id,
 	if (!lpi_id)
 		return 1; /* invalid entry, no choice but to scan next entry */
 
-	if (lpi_id < VGIC_MIN_LPI)
+	if (lpi_id < VGIC_MIN_LPI ||
+	    lpi_id >= max_lpis_propbaser(kvm->arch.vgic.propbaser))
 		return -EINVAL;
 
 	offset = val >> KVM_ITS_ITE_NEXT_SHIFT;
-- 
2.47.3

