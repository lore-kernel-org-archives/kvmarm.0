Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796467299;
	b=nCbT5MvVkjyqVEELkQ4jDSj76IpE3Z4u7mP3olqwthWO4snWyH4kfcsRog+sxxv5jXn7
	 zdxip/SmBSmHraMMu396HTprxav0s76uErxY2ecCxNPH0bLT8aXg58jsnil7MotykF0O7
	 nITqNNzTXKY5bQTSj1XMfOQsCCBprprtTy6rcL8Y8VbjaQm4ZLeRCRlbz9Wd1QCLSB4LI
	 mesx1wKjdUk8YNu+uowLJ2VGkzfBvXnF2sZs8wmI0V5iJsixtpUDWYo/PiqN78WalNYV3
	 43VNdfYdxwwFrweReEm2ZCXSLOmIFLyiIBEAQZSlf8ukTS8eUnd6eyV7ziChASF/u0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796467299;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-SA-Exim-Connect-IP:X-SA-Exim-Rcpt-To:
	 X-SA-Exim-Mail-From:X-SA-Exim-Scanned;
	bh=0phzU527MtQzvo59bSnOYZ8TTa+k1lH4yQD/De5RKlQ=;
	b=BvqMHWDElU07g8A1xWmYitjnZjiXLGYqxqtQLh7nADRZDdu/kjHf2zt5frSRsOnsZLeP
	 01kW5dLVC0PPWamcOFszvaS7VV26Bo3EUwi/b9t2R4NsD+CtUtZe+JKhOFOZM/cxBh2V+
	 Ri4PFtH/oe9GKhEe2Ybga+oYBW0xQvf+H4hiKcSh13EvGQHIzFAJ+OEBvIv3tYhRu6zkO
	 BECkRvtPrngkEpVnuQtIsBAyNOF1bFIw6HuH8tkd/zFB5iwnRZv/nPRA8TgwEuIVI2BoH
	 YKmrqOsqq3y90ZxD5N5lTa+/bJgZqy+3hPh+mv5ECRANFzibwFoUSh6Ju/Noepmf0/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CW10no8C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8501C60A2608;
	Sat,  5 Dec 2026 10:41:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CW10no8C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 61EB31F00936;
	Sat,  5 Dec 2026 10:41:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796467299;
	bh=0phzU527MtQzvo59bSnOYZ8TTa+k1lH4yQD/De5RKlQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CW10no8CaWlST7MUWvppXlEWZdprYw/iy/BJhIeRxZsDxxq0MU6HarbleNGwIkSSw
	 QmqkoP4i0/xUDhKiWQjmrVugpW9CA8gHtrzgNYEmZ4KE6IQ0GGZDGSz3rhSYKoWIgT
	 YBZFrBRMkJhrc7D3QciRBVhvAievdoLKUONSS0TjC91KiocDSHhNNhr9ma8PFkf8zQ
	 DansHgksL4oi2YQrHPU2QhpNY4rSD4IUFBmVvDLzqwyQwt2zbmUyMkD32EuRtWAFOe
	 Nun9tiuYfSwL844RHplUW1Vd/wj7vU3VBOMPqYUaQYlArqpOD5Xgpn6g6hu+b0hXWL
	 zNgvayaGqOMLA==
Received: from sofa.misterjones.org ([185.219.108.64] helo=valley-girl.lan)
	by disco-boy.misterjones.org with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <maz@kernel.org>)
	id 1xZnCz-00000007UT8-13yD;
	Sat, 05 Dec 2026 10:41:37 +0000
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
Subject: [PATCH 6.12.y 4/5] KVM: arm64: vgic-its: Add signal checks in scan_its_table()
Date: Sat,  5 Dec 2026 10:41:30 +0000
Message-ID: <20261205104132.1432014-5-maz@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261205104132.1432014-1-maz@kernel.org>
References: <20261205104132.1432014-1-maz@kernel.org>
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
[maz: added cond_resched() for non PREEMPT_LAZY capable versions]
Signed-off-by: Marc Zyngier <maz@kernel.org>
---
 arch/arm64/kvm/vgic/vgic-its.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/arm64/kvm/vgic/vgic-its.c b/arch/arm64/kvm/vgic/vgic-its.c
index 3a4487d3da32f..00eb391c34729 100644
--- a/arch/arm64/kvm/vgic/vgic-its.c
+++ b/arch/arm64/kvm/vgic/vgic-its.c
@@ -2155,6 +2155,9 @@ static int scan_its_table(struct vgic_its *its, gpa_t base, int size, u32 esz,
 		int next_offset;
 		size_t byte_offset;
 
+		if (signal_pending(current))
+			return -EINTR;
+
 		ret = kvm_read_guest_lock(kvm, gpa, entry, esz);
 		if (ret)
 			return ret;
@@ -2170,6 +2173,8 @@ static int scan_its_table(struct vgic_its *its, gpa_t base, int size, u32 esz,
 		id += next_offset;
 		gpa += byte_offset;
 		len -= byte_offset;
+
+		cond_resched();
 	}
 	return 1;
 }
-- 
2.47.3

