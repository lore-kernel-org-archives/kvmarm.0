Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797352122;
	b=NEMIdMRP+C3fEf+fB+X4JXoTj/v/Rnp1DvETzdvFbdpSfRajxW5b0vTV7sC8wXoCHVQU
	 N1a2jLDY1mSktZoA4zdgHXqxfVWsTWbUP70yCYzrwaVdVkYL8IeQpa9T/PYWbdgxqXS2Y
	 n6knwLaW+RC+U3HyBKp9bZhWFQaInhhLFcL6BnKbCkLk3IWoPEdoxzlqlhI0HjVbuID2N
	 hr5KPvTqXY1YS5nYur0M/J8/M1zRF1V0dM5pBpNd1osFHHotZ1lWN65opr5fhksfb9FRH
	 91Kfj8KMzdEA0P04LsJ0x45zY+ewEAbr6MU0Orrh9psXE/toSysGiQMwcakYUI9vEqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797352122;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=F9QaHqhcYajjIAmPEj4yiEmYahEawjfmY3WQ+EXpT2w=;
	b=iNLYkO5DkD4BY69ESlqQZRMsBi+xTodthYwS+0ZjFe6m5gy1zA6VswfO31uYKNt05KdU
	 2QFcMIFlKXTM9JhSel0tpDjTFr2S5UNhcYr8Nb6gd7otDEwarXUYTJkrLZXOvkKefXgpg
	 T1H6Fd0daRR6IaTdUaKJO7wZnrz0993Ebf6KbqNM7FqqNMzBesP/R07wUyZvcU40Mrhao
	 DwPmvPrK7E3SINY5Z9rN0jgyLJFzeAMtx/O4KBVTKLn7/NJHz+s6DoQZLTLBTlpGahfhm
	 +irR/wVvblcQyO2Qst05tMdogdUYn4XnMDcULmpTeOVy/1ARy4rGy1dpEkb686M0DxA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z2IL7yYa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 549E4606A32E;
	Tue, 15 Dec 2026 16:28:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z2IL7yYa
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797352122;
	b=3RYQFiga0haKQUjfIP5w8R1iQpm5EZDtIfYqVQ8puAP8gz8GsXdU0nxYko80KUCgf0Tu
	 SaztWTtjjTGAdgFrZuhJRW11gD6pE1mqZE4NmTT46DvnhURPgOMjUdsA25RFSeL81qjQw
	 BqvIv4ptZsKUvzRjvyBPpvS/WyLy7UmvFMMn97rhj4+VaezDv0sPqYuCZ119hJqVXhqZ9
	 PnR7aGC4DprZgMrV8g2FuTnUT2+4n/FkmBSRpYt2SkvYpZJrEmGyTdLmOV70QP8Kby3M/
	 TJNBCNxiWCsZMexq3ynXq9KEoSyWxfcnkb3mX/9B/Nfto2Grd4LbDobOChcSUT0RZBQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797352122;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=F9QaHqhcYajjIAmPEj4yiEmYahEawjfmY3WQ+EXpT2w=;
	b=1sZ/Dos9OZ8RSG5rurA0uCBH8DnTjicJlSVen6f11hQwlgNPIFceCx02qtWedZmmOlFW
	 BEU146M8UrrstCO68w3GhBGe4uMT0sMkr/HZfmgCMbU5xejKxu4sieXN8QbyzBGqjXuSc
	 cZWohQ85tYBjCZd4QHN35I299iPWx+luwLYIRsNpe2P4Aoki0kfcKaF9w3vM0Y6vjOuN6
	 LKfFU8+j/3LMccQqyWspKSXAeE7GUziBEGNjqKrfbaRTKFG94cC/G1hHea7yOvDCQ/oru
	 iHVLKjTf5vBMQLQgSsvC3ZjRMR/sJL6OC/XLgYudSKjd6MSnJnwC9VKT4pNmaOK7EsQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 323431F01565;
	Tue, 15 Dec 2026 16:28:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797352122;
	bh=F9QaHqhcYajjIAmPEj4yiEmYahEawjfmY3WQ+EXpT2w=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Z2IL7yYaDv1ZsgG4LH49shIISlGDo5dNVEdWReQmANauHMx0BFgPxeZrwLUs4DOB0
	 G757RL6R8/WSqiifybvNN0pA9voDeG7uIXueNe3rhXQc6kB8+Sq6UJrN2FSwSD7SEA
	 CasU7UbNS2iIka/EDS76qf8CY8zhbLYWS/NnWYRFD51EkS3fmMENkAQzdx8kAsNzM5
	 BhvhRN7KU5W1KZI1vYA86rjPd09Io09rAZTw82pON1ypQTsv1GsNfHc0BEtdfwbuUO
	 LVubvIX9Qhr4nMlP0TdShagL0undWQ6p3kMIUjr9eYh/9a8WmGxLdCG2UQNZzPh60B
	 5Ht5lqspep5Bw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B48355425C;
	Tue, 15 Dec 2026 16:28:40 +0000 (UTC)
From: Raffaele Tranfaglia via B4 Relay <devnull+raffaele.tranfaglia.gmail.com@kernel.org>
Date: Tue, 15 Dec 2026 17:28:38 +0100
Subject: [PATCH 1/2] KVM: arm64: vgic-its: Clear the ITS base address if
 registration fails
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261215-vgic-its-iodev-rollback-v1-1-ebc0e005e306@gmail.com>
References: <20261215-vgic-its-iodev-rollback-v1-0-ebc0e005e306@gmail.com>
In-Reply-To: <20261215-vgic-its-iodev-rollback-v1-0-ebc0e005e306@gmail.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Eric Auger <eric.auger@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 kvm@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 Raffaele Tranfaglia <raffaele.tranfaglia@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797352119; l=1427;
 i=raffaele.tranfaglia@gmail.com; s=20261011; h=from:subject:message-id;
 bh=mFrS3hg33qdj6fkC6hMWTkRyyaok8R+jXXMFyCM3DsY=;
 b=HXdQib/lhkgWiI1kfCPc7W8vMSiSrbw2mrjanxQkv5j624hPBMP6LgNY+HIi0MNV6xcqH56LU
 QrgX6IoechdCWi/8/+fh6cOEgpaSlWxixG1TFD+KjXbzHnnBa590xM7
X-Developer-Key: i=raffaele.tranfaglia@gmail.com; a=ed25519;
 pk=mweuSGNM6vguCTdqa+aiHwMXdgk70suj2wolzCp6XGM=
X-Endpoint-Received: by B4 Relay for raffaele.tranfaglia@gmail.com/20261011
 with auth_id=1160
X-Original-From: Raffaele Tranfaglia <raffaele.tranfaglia@gmail.com>
Reply-To: raffaele.tranfaglia@gmail.com
Content-Transfer-Encoding: 7bit

From: Raffaele Tranfaglia <raffaele.tranfaglia@gmail.com>

Reset the ITS base address to VGIC_ADDR_UNDEF when its iodev cannot be
added to the MMIO bus.

vgic_register_its_iodev() sets its->vgic_its_base before calling
kvm_io_bus_register_dev(), and leaves it set if that fails, for example
with -ENOSPC when the bus already holds the maximum number of devices.
The ITS then looks configured although nothing backs its frame on the
bus: the failed address is returned when reading the base address, the
ITS registers stay accessible through KVM_DEV_ARM_VGIC_GRP_ITS_REGS, and
any later attempt to set the base address fails with -EEXIST, so
userspace cannot retry once the bus has room again.

Fixes: 30e1b684f0af ("KVM: arm/arm64: Register ITS iodev when setting base address")
Signed-off-by: Raffaele Tranfaglia <raffaele.tranfaglia@gmail.com>
---
 arch/arm64/kvm/vgic/vgic-its.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/kvm/vgic/vgic-its.c b/arch/arm64/kvm/vgic/vgic-its.c
index 7e9b265b1f52..27f065946ad8 100644
--- a/arch/arm64/kvm/vgic/vgic-its.c
+++ b/arch/arm64/kvm/vgic/vgic-its.c
@@ -1897,6 +1897,8 @@ static int vgic_register_its_iodev(struct kvm *kvm, struct vgic_its *its,
 	iodev->its = its;
 	ret = kvm_io_bus_register_dev(kvm, KVM_MMIO_BUS, iodev->base_addr,
 				      KVM_VGIC_V3_ITS_SIZE, &iodev->dev);
+	if (ret)
+		its->vgic_its_base = VGIC_ADDR_UNDEF;
 out:
 	mutex_unlock(&kvm->slots_lock);
 

-- 
2.56.0


