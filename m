Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028517;
	b=cDDOADtKBrez8DpnD71SQCTpivOxS4YtiV/ZBAA8w9RyF2m76z3s/fy0oF5pWTC2YfCR
	 cFpyuSccC/3ze7/xgP9pGlMPtalUphaoqvOYgwUuMcQRktN/rkkIIorHGlZy81Dp4CmVn
	 sVpWLEUyPiwGPi6U+MgpzivIwZNigrb1kDNveWnHOfBKMKj36BDIZr3TcH+/MMxa5kPlG
	 PpHO6DT5xRFZEuXg6OV89atO7g9FJVlv42eH07SFrLzJCBLZFavdhM0CpWRWk9ag6E4sH
	 D7SpTslKtH7paoT4M1PIi+INOUtKQPa1xDoLaV0ZWB/qYCVPW7janQk8moKeMvIUrnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028517;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=oTw5eAML/PwDlr2LqrD/N8nTDqXGUoqFZ7/eCSUrPw0=;
	b=KsisHtuGa4nPjLIEBtE/enywIhuHnra4L6ImD2FJF2JSupZqQLBA9qMB5wE/z9QAfpRB
	 44iV5GYoCHvFmKMpEsgNGrXJ1Pak9/o4Fi6cEz27kFXt1XHkfBw88A1Gri7/HUwQRg7DO
	 M1kajhWE8R3ir6NZvd1TVaebISzxGyp179gZ/cuGrA2/deA/8KZA0QobK/8Hn7qiHqh/H
	 Dfv1DQ3ETVcngcKRTPtcga82pkX6jpvp7gVgGYASDdiqO0Bn5N4KqJSARrtA0rmLhTMlm
	 pi8twHz20QEvlfqeVQkTOyU+WtNoEtNKferN6ousV1Z/Osp4QU0Hum3G4VU5TtyTDGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=AHKZJWD3;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B87B5606A33D
	for <kvmarm@lists.linux.dev>; Mon, 30 Nov 2026 08:48:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B87B5606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=AHKZJWD3
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso44741015e9.1
        for <kvmarm@lists.linux.dev>; Mon, 30 Nov 2026 00:48:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796028515; x=1796633315; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oTw5eAML/PwDlr2LqrD/N8nTDqXGUoqFZ7/eCSUrPw0=;
        b=AHKZJWD3T66rMfQTVah0Usgy0RHmou4PUu+NkBpWazeiPtfLnhVKdLzjmXhM1tx0C5
         DNZlevHZN9AYLQnQ+2rV/Nov/61YwZfBa5QREjZFpewafc7EzzIyqxKf6vqenqUxHI/U
         vfNmVm3Kc9XFDjLGDOZBgqIyMbLaKVTGzpmT/QRuk34QQ4JSBEWOIX5htuPzcIIhBlJ1
         FQYvpqIpuXN9UBKR8f8iS6MPXyYVB6ONeOUNfo2DOzb6EAwG8JUk/GL5Vd6OHeSzwnjs
         XlpuHoVSv2IUWOaRIZPfuzJx8E6cUSFGHBh7n52XBzmZ11VXIY6/WqfAXQjdoSwzxa5N
         rY2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028515; x=1796633315;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oTw5eAML/PwDlr2LqrD/N8nTDqXGUoqFZ7/eCSUrPw0=;
        b=ofJ0Zu4VD+YPiYvanggmp+dgxjaz+sTe3lESCmyVz3OcMZqGjiMpqBJbK/2YPZ58mv
         I62bnVQA8WTeSGoBkolgkrJsuJRI5gXuiUyRCcb8u7pNYk3GXbYIYwY2DBDpQvKrqpkX
         NZD7ZlH48el9AgRXnlgPYYJuf5wie12Ev1Wn4LNStRyRhFK4r1h31mMVIO/23C28QA24
         qQ3fy9XURAi+GfG5CAp8aznvzrWVQcATJaDDTzkHZIn54V9M4B92yuTciTDgFVmfVSel
         cyzlvPI3OJx5U2jCXSrunqKvCYTgO6NDlqhwPcgpDFizLETu+HgYjfCNHl+LGOy+TGdg
         DvDQ==
X-Forwarded-Encrypted: i=1; AL+hErFVrKUF1iQwiqXNiovSKoo73/gmggbQVgXZIHYd3JGmRSo086fhm+atK2/R2xjV64LycWgODQU=@lists.linux.dev
X-Gm-Message-State: APuU4Z828IC3oYR/RVQy7fGFBBQwDy1PQ6yi5tm25mk4tmqceI8lFYkJ
	RzQ3qdS3EmmWniDFlKWeF7kNBawLK2h+n+LsbtgHy9JauqUXZD4ecExPut3Vb24WuZo=
X-Gm-Gg: AZFdTZfEG7jvez47EQOCh2m+mLtmsTbXg/Rze45qiBQxXy6J7Jm68T6E+xGnQU9FaRL
	+S39aIM207dxGs2UFukuS9N+L0jMydYsNQhfl5/hQfl+66njLVS5SdQsa4ScyDCxUFyutXAqTHT
	PGAJAscfm1EbeZC2/7/ISobajMUw4O09rR7okgHGACE1BP3+TR122SJGWwSG8+y5hbbb47Gd8au
	6X9mKPl7ee4JboFiLROBEmqZ38QztKZ+u0+s65lNCZZHsJpKkT2Ku0ChXhlEBJajjWRNIEZyle9
	9sEiwsIGtCj0H5MRj0b4kUxgM+5qY7+F0YKufcSyTGsCPGyAchLoBeQkrDNb6vNj8pY3wJmPZhp
	RCprkGS5/2ZvD3iqRM5PdPsAPz7QodMXpcVCL2UsIyP+tmftIpb0lLmoVIihAnn79bNn0AcmMpX
	O121lML0sZs92qjqHmKXVB7/v+jLLIP8dJ69np/35zdSkfe+LLxjc2k4OCp3OoSxMFzVcylaI35
	paPGRry2HJbZzrwhS130IxRA4MK2/+pDby2DgwFaRItVff1n9jxpJ7SPZtZ2OmQCWMeRzWLgRMl
	0sX97CJ2Hcsa2tkjdmI=
X-Received: by 2002:a05:600d:4:b0:4bb:8898:a591 with SMTP id 5b1f17b1804b1-4bb8898a596mr598027515e9.15.1796028515134;
        Mon, 30 Nov 2026 00:48:35 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a1e8bsm746281595e9.9.2026.11.30.00.48.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:48:34 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Mon, 30 Nov 2026 11:48:16 +0300
Subject: [PATCH v3 4/9] KVM: arm64: Discard a pending SError when resetting
 a vcpu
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
Message-Id: <20261130-double_exception_v3-v3-4-864856664b26@pereq.eu>
References: <20261130-double_exception_v3-v3-0-864856664b26@pereq.eu>
In-Reply-To: <20261130-double_exception_v3-v3-0-864856664b26@pereq.eu>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Rusty Russell <rusty@rustcorp.com.au>, 
 Marcelo Tosatti <mtosatti@redhat.com>, James Morse <james.morse@arm.com>, 
 Sebastian Ott <sebott@redhat.com>, Eric Auger <eric.auger@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>
Cc: Dan Carpenter <dan@pereq.eu>, Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, stable@vger.kernel.org
X-Mailer: b4 0.16.0

Resetting a vcpu with the KVM_ARM_VCPU_INIT ioctl keeps a pending
SError.  We used to rely on vcpu_reset_hcr() to clear the SError but
commit f1ff3fc5209a ("KVM: arm64: unify code to prepare traps") changed
it to only reset HCR_EL2 before the vcpu's very first KVM_RUN.

If we reboot a guest while there is a pending SError then KVM delivers
it to the freshly booted guest.

Clear HCR_EL2.VSE in kvm_reset_vcpu().

Fixes: f1ff3fc5209a ("KVM: arm64: unify code to prepare traps")
Cc: stable@vger.kernel.org
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
v3: no change
v2: new patch
---
 arch/arm64/kvm/reset.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm64/kvm/reset.c b/arch/arm64/kvm/reset.c
index 26081d273408..4b1917b48edc 100644
--- a/arch/arm64/kvm/reset.c
+++ b/arch/arm64/kvm/reset.c
@@ -204,6 +204,9 @@ void kvm_reset_vcpu(struct kvm_vcpu *vcpu)
 	/* Reset system registers */
 	kvm_reset_sys_regs(vcpu);
 
+	/* Discard a pending SError */
+	vcpu->arch.hcr_el2 &= ~HCR_EL2_VSE;
+
 	/*
 	 * Additional reset state handling that PSCI may have imposed on us.
 	 * Must be done after all the sys_reg reset.

-- 
2.53.0

