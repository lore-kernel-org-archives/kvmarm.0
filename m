Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.253
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205969;
	b=dkpBdQ/JQlbT4uoAmXblcUBMn0HU6A1/i6NujBzPjWb7ncyLlZj9IoKI+2IJzhR6Heq8
	 ia9px2UeiXf0IC+dt2oLYJV6G2SaRQQVYfNoTXHZ5KIv5DoCdJOACryBFfAxEQ1DZVvSZ
	 3pEfmLAdx22KVMBD1nHoUgSy0cv89pYOwP6JpTLVsa7ovZ59RDtRArNjeHLl/cWZYX2zg
	 Hf8faLeTc9UhGV0E0JnWWssb9TK+l1oyASgQf6If3WmenhUPDsufuNPR0e31n52SCk086
	 hON7V6RgnXY7rktZ6PvFZ7y0vuwMkiZ0SL43HjP4P+zM0vBz3/K17IeeC58ANz7pUPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205969;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=8xhgWbG3u6GhrFgsaXMN2wQZlKeMhq5mEJOSqTN5OTs=;
	b=1vIiAuDvBXgf4Y5sil8N5o8U/DINeNlyOpPYI1iE1lMfA2f1vBxYzg7gPsTdFfS0+tEu
	 VA/8BBrmkURw36/LyRH6+C2qRwFAhyIZlCYXwP8LiAFrssgljHmz+eYjUQuCq9A4DMRyy
	 enD73xqQoGdf0GZAUYX4p/ApSIL7dVlB0YCJgJcEFCETLtRHzBj/HPMs89fS/xXlUwxOf
	 HYGBx7oKCkbWl/GCelDt5cbZdHM6Bp1N02tZEgjHZxQqSbGBBK19hKGrF9Nj1BMTHn30B
	 pd/kspYBpEs2355cYCO/ywBbLeRo5/ztJSHERaZscgzKav/R6psGfqY2gNmsdCtTF8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WbbjedSu;
	arc=none smtp.remote-ip=91.218.175.253
Received: from mta0.migadu.com (out-253.mta0.migadu.com [91.218.175.253])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 457C5606A325
	for <kvmarm@lists.linux.dev>; Wed,  2 Dec 2026 10:06:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 457C5606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WbbjedSu
X-Envelope-To: kvmarm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=t+3tDBHxb2MOa4zJAyt6WA1Wi/wHy370oed8Pf5B6QM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796205966; v=1; x=1796810766;
 b=WbbjedSuqdwxgukILSkiP9vn40YkNJM40rDZeNxcDZMH7GbVquQ9KmL52bq7vZV7bVlqe0/A
 63sBxI8E0bakbzG4yPgNlrfpL7WzaWV7mkvzcek0VPSpYVSkE7iX9cMlkr09F3V+OpImZaFZNI4
 TjE8/2wYrbdPpuiBqD/VGb2I=
X-Envelope-To: kvmarm@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id d7dfce392a96da8d;
	Wed, 02 Dec 2026 10:06:05 +0000
X-Mizu-Trace-ID: d7dfce392a96da8d
X-Migadu-Flow: FLOW_OUT
From: Fuad Tabba <fuad.tabba@linux.dev>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>
Cc: kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Sascha Bischoff <sascha.bischoff@arm.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Fuad Tabba <tabba@google.com>
Subject: [PATCH v2] KVM: arm64: gic-v5: Limit IRS_IDR2.ID_BITS to 16 bits
Date: Wed,  2 Dec 2026 10:05:59 +0000
Message-ID: <20261202100559.1607674-1-fuad.tabba@linux.dev>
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

KVM limits a GICv5 guest to 16 ID bits, but a userspace write to
IRS_IDR2 accepts an ID_BITS as large as the host IRS's. Without
two-level IST support in the host IRS, KVM backs the guest's LPI IST
with a single kzalloc(), which warns and fails once the IST is larger
than KMALLOC_MAX_SIZE.

Reject more than 16 ID bits. Userspace writes to IRS_IDR2 are new in
this cycle, so no release has them.

Fixes: 71091136d1452 ("KVM: arm64: gic-v5: Handle userspace accesses to IRS MMIO region")
Suggested-by: Sascha Bischoff <sascha.bischoff@arm.com>
Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
---

Notes:
    v2:
    - Reject more than 16 ID bits, as Sascha suggested, and drop v1's
      KMALLOC_MAX_SIZE check. With 16 ID bits a linear IST is at most
      1MB.
    
    v1: https://lore.kernel.org/r/20261126100023.1286902-1-fuad.tabba@linux.dev
    
    Tested on FVP, VHE and nVHE hosts, with and without two-level IST
    support in the IRS. The vgic_v5 selftest passes. A reproducer that
    sets ID_BITS to 24 and restores an IST that wide hits the kzalloc()
    warning without this patch. With the patch, the reproducer's
    IRS_IDR2 writes with an ID_BITS of 17 or more are rejected.
    
    Based on Linux 7.4-rc3 (aebb727447640).

 arch/arm64/kvm/vgic/vgic-irs-v5.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/arm64/kvm/vgic/vgic-irs-v5.c b/arch/arm64/kvm/vgic/vgic-irs-v5.c
index f73349c02656c..7a615895d997d 100644
--- a/arch/arm64/kvm/vgic/vgic-irs-v5.c
+++ b/arch/arm64/kvm/vgic/vgic-irs-v5.c
@@ -648,6 +648,10 @@ static int vgic_v5_mmio_uaccess_write_irs(struct kvm_vcpu *vcpu, gpa_t addr,
 		    vgic_v5_irs_ist_id_bits(&irs_caps))
 			return -EINVAL;
 
+		/* We limit the CPU interface to 16 ID bits, so match that here */
+		if (FIELD_GET(GICV5_IRS_IDR2_ID_BITS, val) > 16)
+			return -EINVAL;
+
 		/* Min LPI ID bits must be greater than or equal to the HW */
 		if (FIELD_GET(GICV5_IRS_IDR2_MIN_LPI_ID_BITS, val) <
 		    vgic_v5_irs_min_lpi_id_bits(&irs_caps))

base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.47.3

