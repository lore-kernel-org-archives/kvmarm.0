Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798022693;
	b=rFc/JWigrfh/Prdtpuj6HdmspJEX/metaNy9YZ7NF1nHZW8yx6XRGl2N2ODgPv/GIcBX
	 dIo2pfI66mVPUBmaUAFUOS9ek8dD9MLqxv5l2872hHO1jWVpoBuQdATge5nR9ocLOht1x
	 8iGmZdPEIMWVD/B+k44SAXwUcSbwlKhYsVabnlYv3ZiWRs/4Z6pSKeT+qGSM7NSZxNpX4
	 epeLIrKTsX28VD2v96hJFCjSOT35mJghAB5O8hxWhN9fRO2jfWWjjxZ0lNht63wd0d/Z5
	 IFnkd1fEZtDVUXxXP2hwwN4fzhlIcWtIqtJ7v8aN2v3nbzor065kMTI/6ynFdlse+hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798022693;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=6WXRtnw8Rbz1tHcSQuPcuGjkUvlTu+a0Xt3s2X17kl8=;
	b=v1NQQ3YZRi5f+2AqtZETkslVAJrju9hFnTMyNvZ7p2C60Hpb2fGcG3HTDmoNMYBjmx/P
	 psSaKI7EHa9lfzC/ubL+g+GhdfWFwNq8EyvFH3aN7MDCcBxmZg+TpGjv8mQpVmtgTEzcl
	 heZP4bz5N4pvI5RmjG7Lo6ltBplDBwDdwwjQ6MLFVngGlU3i+20IhRyJJXmy5s/loeceG
	 vB7vfvdQT6v43jX2xKZktuCqpB9JczM4TGBqpXyn1ngk55Yf0Ju7jn1tks6aMp1dpp7EX
	 GON8cglDI5qIyRcCplQaPXpnuXizMx82V6LOOYKt846gUIKoVmJbObrPlwPZSLVittA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rmp0MLdh;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBD38606A31A
	for <kvmarm@lists.linux.dev>; Wed, 23 Dec 2026 10:44:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBD38606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rmp0MLdh
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f743644693so11084035ad.3
        for <kvmarm@lists.linux.dev>; Wed, 23 Dec 2026 02:44:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798022692; x=1798627492; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6WXRtnw8Rbz1tHcSQuPcuGjkUvlTu+a0Xt3s2X17kl8=;
        b=Rmp0MLdhUuypz2xpZ7H2FeiEVBgusIYGXusVmRslgvUJK1JzyKxNia+9+G7g8bNDLM
         4Q/vOf1+w6zqhFeeC77ZuUMH7YKaUXbclhs93tnme/y6yhsK17l/AqwrD5dMT13ceE+Z
         JgM2bDp/aUNBehYvn4U3tAx39vk46vtliSqti3AaUTmYq1hENKNTIY2XuRXD1L9uuZ0+
         ihPtkMZdDXoanJxeTvpc/w0mk8Hfuz7hkVyRFbFmqqIckVjARzSRZqpBum66WOHvJ3rS
         i4kRgoi0NKEtFPMOpoajQyofu3j22epdb2xFp3FCuybjse9YQ6cq8QLdY0iTp+gYr/Hu
         OUrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798022692; x=1798627492;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6WXRtnw8Rbz1tHcSQuPcuGjkUvlTu+a0Xt3s2X17kl8=;
        b=XrqxQsVP9OUnDLj+GRmdvY1PBE0TsZ/RKIuktC4GxRI3Qx0ShIQkozGsC0cpQxyQyX
         pCCZZxDmVONjdIrWQkqvrFs/X9X/vTdWinWp3JN3G7R9FThMwNv37utA4pnGIIiLLHsR
         TH+EGa6aS3i3YPAtVIh5qi4hxF6ZniBi0i8979Gfhk8gwkaUDPiaBEwaGAi7j7P9X6X1
         yj3jY9ZsQf8n16t4kP+5Je+n6muuhGQVnElmJXNSJgF9KxUpQu9poF/knVr3HFzusPq0
         aRk+ZEPjAJSspcfrllNMMbj/ISlRc+2l3dTT4PxQhJV2t55lX5+OrMQgNlGL6V0UYLnk
         nklQ==
X-Forwarded-Encrypted: i=1; AL+hErElT8pgNRjN/lR/M6Z157dnFkhqrwbrb8B0EDLA99lrzBwQw+K1vr9tOM8lV+M+1rDYlYL3UPc=@lists.linux.dev
X-Gm-Message-State: AB4q+uG7dxbME2QiXYzVq22W8AcJYSzAbOLVRcfNkmW1aGq5e7GGwHFt
	58l19nrCM+m24DTgH+LvISOeXQePMVyLLg+cZ5OL8BH6iVUQG604tuic
X-Gm-Gg: AZFdTZfVMGAgsu1e3n4Lo9WVaCVbxwIHilq4mnDNz0CvCwYXaz0MSewblQgdTFWPl8S
	LnbEZp28BecLFYtptCfwGt+emO9Lhs8GDBNfZORvse8tZmwDIZQctSX8wzASphQrdZzaOEiQ7dp
	N+xkYZLr2NS3zlThpoYduNihTdSblIs6vwj9yYfMdHEFMRVMZyeq1FJU8uQbLCbJk5iZlCCDy5T
	qkHr4mTglEwEExu+SKj4ip01gXHv2OnqHZ7U0hgZNbkiVpwCt52/QJAJ47p3sAuVBh/OpB+GBZz
	nGDvcz+NyY+Zv4nJMiUwRQogoit92oGSw/0TkPvzg9f5pVkx7VYoiuDDaozTK2Z8GYV7+zWKXeD
	rlLONWM+PvPmXcNe7Sh+9ssd7ahdOMKBRIndl6CamakIUcmhPmgCUBjis6/9ck0Bo033PkGokye
	gLGjA7n2G6b6/Q7gD09dV9nshmU+ycyHI96Id4b8ShcjvfkYn2fVw0mEg+m2KctfxGrcS5kiM7T
	p4vNWl7tekSGT4mS2RhAJJgsHdcb3JlDBM/D1NQTf2ZvO+cI9R3ADK0DqZT9GskP8uNTJmIspDP
	/G7lBuqFrFVZZmjn1w2D3RM2/JZdxuKqedmrXpdBTEUQzcaiMpBD64sJZEzP0157Eaw=
X-Received: by 2002:a17:903:9cc:b0:2f7:5605:4f10 with SMTP id d9443c01a7336-2f772373befmr50218795ad.57.1798022692016;
        Wed, 23 Dec 2026 02:44:52 -0800 (PST)
Received: from LIKEXU-MC4 ([43.132.141.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a21297asm36740135ad.18.2026.12.23.02.44.49
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 02:44:51 -0800 (PST)
From: Like Xu <like.xu.linux@gmail.com>
X-Google-Original-From: Like Xu <likexu@tencent.com>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>
Cc: Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	kvmarm@lists.linux.dev,
	kvm@vger.kernel.org
Subject: [PATCH 2/2] KVM: arm64: selftests: Accept NV DoubleLock compatibility writes
Date: Wed, 23 Dec 2026 18:44:42 +0800
Message-ID: <20261223104442.76038-3-likexu@tencent.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261223104442.76038-1-likexu@tencent.com>
References: <20261223104442.76038-1-likexu@tencent.com>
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

From: Like Xu <likexu@tencent.com>

On hosts without FEAT_DoubleLock, KVM intentionally accepts a legacy
DoubleLock=IMP write on NV vCPUs for migration compatibility while
keeping the field NI. In set_id_regs, test_reg_set_fail() attempts to
write IMP when DoubleLock is NI and fails because KVM_SET_ONE_REG
returns 0 instead of -EINVAL.

Validate that the compatibility write succeeds without modifying
ID_AA64DFR0_EL1, then write a genuinely invalid value (1) and keep
verifying that KVM rejects it with -EINVAL.

Fixes: 49da9872a6a6 ("KVM: arm64: nv: Don't erroneously claim FEAT_DoubleLock for NV VMs")
Signed-off-by: Like Xu <likexu@tencent.com>
---
 .../testing/selftests/kvm/arm64/set_id_regs.c | 20 +++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/tools/testing/selftests/kvm/arm64/set_id_regs.c b/tools/testing/selftests/kvm/arm64/set_id_regs.c
index 1d2cc25cb3f4c..b81523b98797a 100644
--- a/tools/testing/selftests/kvm/arm64/set_id_regs.c
+++ b/tools/testing/selftests/kvm/arm64/set_id_regs.c
@@ -425,6 +425,26 @@ static void test_reg_set_fail(struct kvm_vcpu *vcpu, u64 reg,
 	val |= ftr;
 
 	r = __vcpu_set_reg(vcpu, reg, val);
+
+	/*
+	 * KVM accepts the incorrect DoubleLock=IMP value exposed by older NV
+	 * implementations for migration compatibility, but keeps the field NI.
+	 * Verify that compatibility write, then test a truly invalid value.
+	 */
+	if (vcpu_has_el2(vcpu) &&
+	    reg == KVM_ARM64_SYS_REG(SYS_ID_AA64DFR0_EL1) &&
+	    mask == ID_AA64DFR0_EL1_DoubleLock_MASK &&
+	    FIELD_GET(ID_AA64DFR0_EL1_DoubleLock, old_val) ==
+		ID_AA64DFR0_EL1_DoubleLock_NI &&
+	    FIELD_GET(ID_AA64DFR0_EL1_DoubleLock, val) ==
+		ID_AA64DFR0_EL1_DoubleLock_IMP) {
+		TEST_ASSERT_EQ(r, 0);
+		TEST_ASSERT_EQ(vcpu_get_reg(vcpu, reg), old_val);
+
+		val = (old_val & ~mask) | (1ULL << shift);
+		r = __vcpu_set_reg(vcpu, reg, val);
+	}
+
 	TEST_ASSERT(r < 0 && errno == EINVAL,
 		    "Unexpected KVM_SET_ONE_REG error: r=%d, errno=%d", r, errno);
 
-- 
2.43.7

