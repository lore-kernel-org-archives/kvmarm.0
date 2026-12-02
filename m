Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206161;
	b=mVPYLjiV3IkkYe6IPqcGloqYj2SXGTPMycZ5so+ThNh4gBBDoGFtGC4mDlqd8D6EpPFy
	 x5BMnLvTezRRald+VGGs7ltoC173uuF8SPl1G0cJzSgdFRTuMrdTbke6Lf23dbpNNij3k
	 ZTaUw07abEBzCOXj48tc7bw9rZjvkNg6MPKQwcn8eI2YElxrrJ7DQffyq5dbr85FSCk7Z
	 QQk3zmHhj6AYauVcSDnlG8s/VAHUzUTc7x0jvd1sVxBkWIha/Hg3KJscnJ9YdEBhixZba
	 LoIzeHpqmOhs5hJYFT+9ZxqaLPMrRqvPhUno1YS0GWT7266lYun2GF8nOBWGuaND0/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206161;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=fed95ICP/4DcuinrbnvEcJYCmfFCRgp6d/AEoq1Yb/E=;
	b=HihEghu9x9RTk6kdI2567o0Z6HnGRasI1DGM6FrQNXeokmcrlOZHNHIHauVPQGRJ7mpe
	 lzHqgtVb2yxDL5k4XTdUHCNyTPcgkgDsrbW4SuV+KV3vJDwLBqQ2VJQnV8AslawnJeAHN
	 SlMIM8O6YExgEPw40kuO2tLqP/RYuj+qAkXNtl6M5wvN9+e2KzyeeTyqzZFnBJ8Cl0CPk
	 l4fF6WKyFLmV27Cd5Klflj2xNZ5Eso4xHAAp1VTn/sSl+EmSJfeYG9Ec+lnH4XC6u5i28
	 d2QbE7BbKzxuz3wAp0O+nFTXMpzkGpZBqxQMExvHHrXLFUSTQwcPjDk4AskxjnP1ouQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=JQvyHNrx;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5C28606A322
	for <kvmarm@lists.linux.dev>; Wed,  2 Dec 2026 10:09:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5C28606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=JQvyHNrx
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4aa5833c263so12271956f8f.2
        for <kvmarm@lists.linux.dev>; Wed, 02 Dec 2026 02:09:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796206159; x=1796810959; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fed95ICP/4DcuinrbnvEcJYCmfFCRgp6d/AEoq1Yb/E=;
        b=JQvyHNrx8RRWwypB1A6fmvPJjwJHfgw3+jgtYhS9b6VLo3FW3Qg0G1pY3eODfORJkA
         YrkWcFTCm4XUhQy1+Zv0BnKQYPAHXEs0GowhhHgqoSCJgPvgPCCDYT8cejCMrUt5FEnu
         N8UrP5rR98HNGe0Bj8rkN/NV0tNSybz2+h2+ULCx2pl1tjB4Hm2YBxYuFjvxSSrIpkCj
         qVd8yabVlc5NhMIBsUYKpVobqFHOKXPYJS+5xCklDAjR4tnOCGSj2vjJtBhK/yaeb6Nl
         awOmXpIMsokLULmdBxWp6QU9SsRyL3Vl4cepFMOqlLv0/It3+U6Hr8pOKJU+f3DIaoxB
         jEzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206159; x=1796810959;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fed95ICP/4DcuinrbnvEcJYCmfFCRgp6d/AEoq1Yb/E=;
        b=ajZYof1Cm8PLTUnm4Bt1tgkUmTMCsO161vXQU2TnRmH0vlUxpcT4OGwePFOaIM0f2W
         CPXpwuEayr2nPohGtCpIdKWWfl3fP7n562iXZHsLotNvOlgiDYDQHFpT4AzpXIRHYvQs
         OLIazrKcm47rHO12W1Dhy+OdcVg1YeCFZKPVJRZlvO2L+7uDLSjtF4XNdR9q0pzM95Ho
         +4P12EIcvQDT5udDDPSQeEQ4BT1qaEQg/uC7+3ji7ompgP4JJ4vBD2MCw+iP+oNYvLkk
         kfTS4m4pd31lCP/OgVq4BWeNCGvnPx5dCCQZBJsSKeeUkyFRkMkVL3H7WPNtxxmmXji0
         x9Vg==
X-Forwarded-Encrypted: i=1; AL+hErFcNGTaiIWloS7ioj0BQFtjPThzNCIcITxNBAJOzSoSXaVeoF5o8tFQGGrTuxZElBD809BSm/M=@lists.linux.dev
X-Gm-Message-State: APuU4Z+sv/gquzSvdbBli/S/cE6JZcZWWzcTO32oX0zWG84xjhyZnofE
	T2bKpJhRXejwIwSClilvzoW/FuKtTeF0AOac6/d3v1jncgwkiYIiFuum6UbmseyMj0lTo/8KKMY
	VvEhYj9JA6w==
X-Gm-Gg: AZFdTZeKfsv1RZC/jx7dn2fHZfrUnrTOnpaLj6DBfyr1OeIbJBVwEIbPHnEFAYBNoEk
	eDhYWBe/mKqm66C+Q3sCZjTemCXbHNomZlxS/MQH7Sz0e3cf3Czgcwo7y5Dp/VPt6SlJFkFJCgZ
	6JDdL8Enuc9lQc6GiPo8BQAGnlU9p5wjr4g5dYu3zelbqCsOLzRRGDsZf/cNV2ybwpsOZkq2nG6
	2D/pbyiKxtyZYx54zpKxGS/VFAusGoLuEGdBZDFKvIG1dsverDEHTr6OY8zCdjvmgxgUe7qtF+I
	TY5iDE04yFiG09nXegTK6SgxdB/gmanW0gDG6D9BZOBi8PF20t3gEMRr92sxhk3bGkquuuASd57
	fA0y5ZgylK79xwjjY7aQ7oGVU6hby9ZRjbNYYssArK8i2FvdsgaKijamStWccNG0hx1PORcS4Xx
	3iW8YSefhuqvbu74AzLv5BGOTxnQtJNVQwY2ByeYkhcf0R55fZKqhqc3+HCDFsHd5DNAF+OiVz6
	hAuN1FBbUQOgGv86wbh0ICY7MpnwDWfxjLHKuhPN6jHlqWWY8TLLR/IhXzBbO3HHpZEIUBgQtQ7
	l6rW6jIKxMLeQiLiHWcpJSGqUeS6OXQaRmHwD/Pv
X-Received: by 2002:a05:6000:4b03:b0:48d:ff71:dd9d with SMTP id ffacd0b85a97d-4abb2ce4d3dmr80196645f8f.23.1796206159328;
        Wed, 02 Dec 2026 02:09:19 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a68048esm80240212f8f.29.2026.12.02.02.09.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:09:18 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Wed, 02 Dec 2026 13:09:00 +0300
Subject: [PATCH v4 5/5] KVM: arm64: nv: Check for pending unmaps in AT fast
 path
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-nv-tcr2-v4_send-v4-5-6baf9cfdae8e@pereq.eu>
References: <20261202-nv-tcr2-v4_send-v4-0-6baf9cfdae8e@pereq.eu>
In-Reply-To: <20261202-nv-tcr2-v4_send-v4-0-6baf9cfdae8e@pereq.eu>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 Dan Carpenter <dan@pereq.eu>
X-Mailer: b4 0.16.0

Once KVM sets ->pending_unmap to true then we are not supposed to
use the shadow MMU.  Test for that in __kvm_at_s1e01_fast() and fall
back to the slow path which does not use the shadow MMU.

Fixes: c268f204f7c5 ("KVM: arm64: nv: Punt stage-2 recycling to a vCPU request")
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 arch/arm64/kvm/at.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/at.c b/arch/arm64/kvm/at.c
index 164fee4f0b3e..4765d400d0fc 100644
--- a/arch/arm64/kvm/at.c
+++ b/arch/arm64/kvm/at.c
@@ -1454,7 +1454,7 @@ static u64 __kvm_at_s1e01_fast(struct kvm_vcpu *vcpu, u32 op, u64 vaddr)
 	 * happens, admit defeat immediately and use the SW (slow) path.
 	 */
 	mmu = lookup_s2_mmu(vcpu);
-	if (!mmu)
+	if (!mmu || mmu->pending_unmap)
 		return par;
 
 	if (*this_cpu_ptr(mmu->last_vcpu_ran) != vcpu->vcpu_idx)

-- 
2.53.0

