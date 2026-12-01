Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796113821;
	b=Zp7p5SGVzQ0hgk696rUB2I6q/zHtEEFowzyjnHNB6i8v2LbROakX97YTy0kJ/UzBtLqy
	 sSn8guckqbRnVYQHk+fRGdxWsdpvc/UyWI1WZ3CF4rXhycwkYICqXq6XUduoraLwSVPqM
	 VAwjcK+4avJtK7Pc0knR3Seq9eg/pfe8h88sebAOjU7bPy3or7BfMfjv2BJ9pGHBMaqAV
	 aLu7bSjhQm5rz+SJ9FhJBTipZuP5I/LMQuNJYKohjgfM7aXJniCfUqXK1Ge7BjGpsIIrk
	 niGtVckq95rRCFBBPbobmz/7eghQsSquWvB1j6F8MHFlpJcIBE9nceKykaRlBPS1c3A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113821;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7m1vvHcDDhI0gmauJJxt/i3+h6Km1K1H0906QkCwAzk=;
	b=AGn5E4xULe3iYlpVvGZmk9CedAX9WllhMER9o1OzX0wbQnkAZQV/x3JDwrTEHZz4L2T4
	 ewmqurIoE1m1H/Z2iAzwWMA9Jt+5FcqsStlEyzFmSHzLUb80DAZyboTJ0lHWuktYdlSjq
	 N/Ke41fJIfB1OfuShVrpSuXlQIvJ9tEc7EWZKRf6BvLTudQaac03skD83v2349OQJpYeI
	 XKykxCDDGEC5t3jj8wittUHq71mzEt1UO365Uj08KJyvVslEgkQ7JU2x1lJeyAQER+4R9
	 vgOCRUmYOpeEI7TJIIZa87UTO6+Jm2CVUJ7PijJ5nVNLD5mCxoNwqldJWIwfrUx0U+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fCGXWjtZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30E97606A330;
	Tue,  1 Dec 2026 08:30:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fCGXWjtZ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796113820;
	b=O/SKciyihZ4IahDZgRfp0ENtHO9f2x+xvsMsi8A9Mbo3LG1rIIXDWb7JxQ+bxCiSPSAs
	 Z+rbuz+XC52HBmhRJkH3EfWJ2ou0ryYMDXVfIXThmSUqowd1hsSWXpWhpeGXy0y57MGt1
	 NB2yJHLOVfGL94iamn3LB/38bUgdzbFAh/hipywxRA2P6iar9JV4Xf3QPktGTpFIzcTVY
	 5V1PFeKoYCQZ/owPaAZxu+NYBb2eg8TwXc0qrywmf3BC/zsc8tuh2zYa32OhuDIdBJ5mz
	 +6wicRGI2F7NVde3ldD+kdEu7Y5I8tonV1W1tpULhrC4WymAUI357WeFNw9F18a9hnA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796113820;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7m1vvHcDDhI0gmauJJxt/i3+h6Km1K1H0906QkCwAzk=;
	b=hDIyl/MkVIMCtfrQFNlaxY73NyhKSJeTbIvKhpJdgLYJOBQNmqy74xWcQsWzngulbK0L
	 +inoHNn1aqbasi/K57sDvetyShu4zGYrl98p9ZNcKXECmxTgGABi2r62whkFpwj8s3mLN
	 NvU068bAs1pDcoRZgeeN5UapQEjp0PbKob7fJqfwcW0qIAL3/tPCscL+sN6p8V3wrI2Bg
	 GnygRqCnZc+s7Yl4wnZ4CW3znkojTAFtfdIyojXKPXC0j8hrVg/6wavuF/24yRtUyUzM7
	 vBybDStd2qP9G9UQJqAov18PKqqPDNgsssO7ATTB8QRi9DvKI6bIR1jhT9olxmODFzQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6717B1F00897;
	Tue,  1 Dec 2026 08:30:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796113820;
	bh=7m1vvHcDDhI0gmauJJxt/i3+h6Km1K1H0906QkCwAzk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=fCGXWjtZJB2fMuSoMDqxOVOfGCjYRu/2Lq926MhNNFK7rDkRFaMceYVb+53Y8v2NU
	 pAfvb76CUzSeQsxkOP7DlyLEHYpmTyDEupVFGnEJJ9x91punzSBnzLs93ZFMMPeOqP
	 SmlcjHFQE2/EwwPv6xrVEDlhzuEeGh+hZ30I6ZT9x4RA3qFg9k7/6FbR71DriAU39X
	 4UP8Ve1Hse92ezPrgWIUONekxQGdYlvfojfmpTonw0J8N/r/Ywcj4rX28z5kIkB16Y
	 NXEbr0BDuovsGf0UAL6dbLayfbganYdqua1S4sGSeCTzIt+XIPS2jUUhs9PXrosHC6
	 U6IOL2iJ1Ft4Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DD5284EC69;
	Tue,  1 Dec 2026 08:30:13 +0000 (UTC)
From: Raffaele Tranfaglia via B4 Relay <devnull+raffaele.tranfaglia.gmail.com@kernel.org>
Date: Tue, 01 Dec 2026 08:30:10 +0000
Subject: [PATCH 1/2] KVM: arm64: vgic-v3: Don't truncate the redistributor
 region index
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
Message-Id: <20261201-vgic-rdist-index-v1-1-1a2264239600@gmail.com>
References: <20261201-vgic-rdist-index-v1-0-1a2264239600@gmail.com>
In-Reply-To: <20261201-vgic-rdist-index-v1-0-1a2264239600@gmail.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Eric Auger <eric.auger@redhat.com>, 
 Christoffer Dall <christoffer.dall@arm.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, 
 Raffaele Tranfaglia <raffaele.tranfaglia@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796113813; l=1492;
 i=raffaele.tranfaglia@gmail.com; s=20261011; h=from:subject:message-id;
 bh=8lf+55TZIm4mW5j3m/ztJlxjqgiOO1p5JvNQ+39uXz0=;
 b=QDiadISJNiFz6M6ieHWJQI5UbZDANcUOu3vkWP4egUOlgya8Hm1uSDJjnzsU8ZfIHwgK9XAV3
 5xHPKG91hW8AwSzj7HxYq4PBOn+mOAfvmt7TBZ8eYgQwr1APLGPEKJd
X-Developer-Key: i=raffaele.tranfaglia@gmail.com; a=ed25519;
 pk=mweuSGNM6vguCTdqa+aiHwMXdgk70suj2wolzCp6XGM=
X-Endpoint-Received: by B4 Relay for raffaele.tranfaglia@gmail.com/20261011
 with auth_id=1160
X-Original-From: Raffaele Tranfaglia <raffaele.tranfaglia@gmail.com>
Reply-To: raffaele.tranfaglia@gmail.com
Content-Transfer-Encoding: 7bit

From: Raffaele Tranfaglia <raffaele.tranfaglia@gmail.com>

Keep the index of a KVM_VGIC_V3_ADDR_TYPE_REDIST_REGION attribute in a
u32 instead of a u8.

The index field of the attribute is 12 bits wide, and the redistributor
region helpers take a u32 index, but kvm_vgic_addr() stores it in a u8.
Indices from 256 upwards therefore alias indices 0 to 255:

- reading the characteristics of region 256 returns those of region 0
  instead of failing with -ENOENT;
- the first region can be registered with index 256, and is then
  recorded as region 0, although the first region must use index 0;
- region 256 can never be registered, as its index is checked as 0.

This was found by an AI coding assistant during a review of the
KVM/arm64 ioctl paths.

Fixes: 04c110932225 ("KVM: arm/arm64: Implement KVM_VGIC_V3_ADDR_TYPE_REDIST_REGION")
Signed-off-by: Raffaele Tranfaglia <raffaele.tranfaglia@gmail.com>
---
 arch/arm64/kvm/vgic/vgic-kvm-device.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/vgic/vgic-kvm-device.c b/arch/arm64/kvm/vgic/vgic-kvm-device.c
index 1c205cb1361f..8bb9508b7a64 100644
--- a/arch/arm64/kvm/vgic/vgic-kvm-device.c
+++ b/arch/arm64/kvm/vgic/vgic-kvm-device.c
@@ -149,7 +149,7 @@ static int kvm_vgic_addr(struct kvm *kvm, struct kvm_device_attr *attr, bool wri
 	case KVM_VGIC_V3_ADDR_TYPE_REDIST_REGION:
 	{
 		struct vgic_redist_region *rdreg;
-		u8 index;
+		u32 index;
 
 		r = vgic_check_type(kvm, KVM_DEV_TYPE_ARM_VGIC_V3);
 		if (r)

-- 
2.56.0


