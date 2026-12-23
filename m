Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798022688;
	b=uZgpIN44kCFnyraMjY+QL514M8aJUS8yYs/zh06nqAQvmJS9MSGiKYnNGByYg52hBSdb
	 uiwx6ioe4gfrBq1DCmaygj2eRhVizIzmOgUPjAk7/A6iiA5a7KfRbEH0UowNi7V/NmvNt
	 Yc6Bkp6Mvh7i5uZzN5VbpYcnyMC4NMFdbB45IPtTJsI9KwWqSA+z+pkTOoKMpjS9Entpi
	 NIolagYmCX2WdC65v044sIb12ptNyi2cOAXHzNNCd817ZDoJBXMgavfTqkAVljUjiDN41
	 YzgAdUWpqUIbHX2UUkbROA4yhUY0BQaTA8PBU/B1WBe2Kbjxn2VUElotCCJx10bh8HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798022688;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mN0py+61+ZGjgyVDjXni5fcqSoq3BlUeUr/IfPTE4NM=;
	b=O+jD0V8NN4SszYKN3g3EZR62CVQQZY09HY8GdMWN6J7iJolNrizvVNIfr8mWpDLTX8qS
	 liHAcJft/SXovhN8LvQ5mUq7tvRIUUFW1PgR/PYdXRzthOAbFS+Xh4xMQ7myW99XKgy10
	 m40b/SU3aBjtS7A/0eXRsVGdxg+3r9HewsVFAj13YboXLbk5PsJoOpS/KLpUbhhG3Ahya
	 OEEsHjzmIdQnHjV3WkW1P5pvo3ErukMgYxRiNxjymKJ42PBViSCnIYvfzjSfN3OJCv8Au
	 NIAqp8PtTdIeEncmH04CdMleig0nBy0xQKCrlK5oI71G2nJE7HXJX5kxicpBba1Nm3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ykdd7w4S;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0EBA606A31A
	for <kvmarm@lists.linux.dev>; Wed, 23 Dec 2026 10:44:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0EBA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ykdd7w4S
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f79ad9e321so3180635ad.1
        for <kvmarm@lists.linux.dev>; Wed, 23 Dec 2026 02:44:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798022687; x=1798627487; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mN0py+61+ZGjgyVDjXni5fcqSoq3BlUeUr/IfPTE4NM=;
        b=ykdd7w4Smiojs0T/bd2bi9H2ahcqJB1YBgPNHsz7iYrPXyWTSMPp7JjWmf61UdTtLm
         mHO/IZTn0lSSZhmkfoUnUzFjb738TEFHdeOSCaHe4BswAAnlScafD4vnJ0TE6TqGHAqZ
         /uTcVXgL48CV6jfztAs6L8d8znt2Ymf16g16UmNXMFZU2StwzKvfLD20svCV0HPxPEaX
         7TfnXbEYyG8XL4Q0hxWGHjJ5CbWxbwyAcmLhHdiTsb4Wkl5NkotyXCTVirsK0WmcmoBE
         FlqdnfwG/bXKnzkkhndgNwGMtn4l1OIJmug0vhIsoJGtViaEWA/J47jYJ+n3+p+uK3Ty
         ZjnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798022687; x=1798627487;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mN0py+61+ZGjgyVDjXni5fcqSoq3BlUeUr/IfPTE4NM=;
        b=jzFscA4NY/5b53yyQcizILAwJxC3i8heUkYy3/5J2pRNcZRycEiqn71pJ4cKEpZQPU
         tXjANw9V3kM9cSX4fGmyzD7MlpnZRcqiftouGpnIny+yVaCl+QqmjceyrYt6zkmVCaWg
         6zVg0zacLurhXDVJ0nNfBMe98wDIx+v+Hq6HVSuxfcyCTAI721nvtE4dY1jThEj89kk5
         WTtFg4+PHTEbgfnhUjL4B3yqJ+7Sa+d8gmbAMYLVskZ+nKyBCbqzAdZJ/kM9z5f9oWJC
         sneaFiYJouqCtohJrIE3ireRj5LQetHxcaMIp92rBKZ2Ju4Ki2sgbgEnUpTk6dYuAujW
         p04g==
X-Forwarded-Encrypted: i=1; AL+hErHfT6cnXW4aYKHnZ1hP1uKPF6lfoHPn/UBAvqPrmH2xMxjQ2IqPFOR4Uw7rUVJP0gavcWIHcts=@lists.linux.dev
X-Gm-Message-State: AB4q+uHKOQvFx7yellO2U6w4HYUVpICJ15I2A1XAYlJScwBXjMPzb9hM
	jbYNETdMbEytB0wAG+L1Iqzc6dfiU7mL61AxgQbIsIEOnzHEVB2UTQfz
X-Gm-Gg: AZFdTZcKuuu8VNtQgRtbu7tb08iqCfOs/sn6IO/Xz5CG0Nn1RFO1eiRCgO8NzzDTpY/
	IdoCQ3cYNjJh5JVcF47jYpxciKBu1x+1MY985eyn+7/2HpmRaqgBEd9CavgXzK0/msyYBcnUFlj
	8eABcFFVucY2z+LvCcaIExXXQosowoDVTm4cBf7fQZRsFpEi3ZzK8VPzPzg3IgHaP1VUl89LIHV
	jwSkqZ4UiB0BDkISeVFRjjRw6jhEW00Aof3MxjEwU0tZzYMhEps6teXvC9M8vz1/wJ2ljg5AkCr
	z6aTCQTGUWBcKNvbA3kBL6wsER6LN5oOTfITpZgTKwVg4C3fJrfU3e9AEIYnLokf8RjtChyW/Vb
	gFHXXZEvYvILnAR6Jv+LsVDpqMGIpWQNJifmHpD7K0ZUzZA0Ir57x0gQJjWTkDPar2I0kxnh1rP
	097UQeJ7nFpkjOerBU3VCPGtWv5qumA6B6TaId3WoRq9ZW7cxeWYrBblaoSfjmXCfvO0oLhOt+s
	RUluUiylXx3bpVDGS3BOyIzyCN4N0kSwyUMiKtmCgtftycLABb1m8bkIO5FKFM94vILVYcdNa27
	Cgj/tmRZDGCZ+K/eVRYkXExBHROpLMcGzymEqCHVoG4IyRDoPdLZ5OxGzYKmuIzS7Bk75OnmORy
	QnNWqH+VmQh9L
X-Received: by 2002:a17:902:e804:b0:2f7:6f9b:7533 with SMTP id d9443c01a7336-2f77210e8e1mr46077555ad.12.1798022687126;
        Wed, 23 Dec 2026 02:44:47 -0800 (PST)
Received: from LIKEXU-MC4 ([43.132.141.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a21297asm36740135ad.18.2026.12.23.02.44.44
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 02:44:46 -0800 (PST)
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
Subject: [PATCH 0/2] KVM: arm64: Fix NV ID register handling and selftests
Date: Wed, 23 Dec 2026 18:44:40 +0800
Message-ID: <20261223104442.76038-1-likexu@tencent.com>
X-Mailer: git-send-email 2.54.0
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

This series fixes two ID register selftest failures observed when
running KVM/arm64 selftests with nested virtualization (NV) enabled:

  not ok 12 selftests: kvm: aarch32_id_regs # exit=254
  not ok 26 selftests: kvm: set_id_regs # exit=254

Like Xu (2):
  KVM: arm64: Hide AArch32 ID regs for NV guests
  KVM: arm64: selftests: Accept NV DoubleLock compatibility writes

 arch/arm64/kvm/sys_regs.c                     | 12 ++++++++---
 arch/arm64/kvm/vgic/vgic-init.c               |  2 +-
 .../testing/selftests/kvm/arm64/set_id_regs.c | 20 +++++++++++++++++++
 3 files changed, 30 insertions(+), 4 deletions(-)

-- 
2.43.7

