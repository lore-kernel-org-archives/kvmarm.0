Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796592257;
	b=A6RqRffHW5sG0yke1mWVTV1z9D7lK3gk1zu1HciSIh67t2ySopjgVLsSkd2XexShZfXI
	 UVxFtgnRWFwplB6lJBUhGreR5SrBlnA8n8z/BS8CpqmQoQq+9Amsf2vYxgoF19r6HwJuP
	 Z1ih7Znu43CDpiSNebJEcBbKH3Kjg+Ms9aSpoqodN+VVjtn1tJQt8DDFYGjz/kmstumpV
	 DenYFl+1FJcrW7IWt81P8EqcL1+07883mCNw+L2nWavzGO0KhrUvOIijg4Smwlx8eZRn+
	 izNWMX2BMpxQ/9J3R3DU5Dq2YkqwGAdC3HaoR2GT0fEBJm1f82x01u9rFW+HdtrxPew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796592257;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=3vqMOEvSdtlL8E/o9H9HuIsTBjxGi+7/F/0W4usYJvY=;
	b=DSJvzpD7667NeY63DCnwe7GZ3InlhgcpUclwIzFKMMTnziYLjIs4wSz0tRFCw1PIFhzB
	 q8wxnej7OutWrRIzXPm+6wsju3wx3D9cwuNuIvc6vNSZfDzrSTZVkymstJ/M5NhjhtSXn
	 /y1fszxzffALBy9NrLM7r+1YevsnbgH9XHkd1OEItQ6g5RIPghFtG+k8dKW4cEt0356vv
	 ThD8w38UNi9KbV9gbEs66COip8do3ahpV60G3tj6j7p+jfNe9N8g8t3ud3M4UUP8fnOjU
	 /VCuYM4zqDORCsBUEORUQAU2q5UKqxRoh7AtPiWvD4tcqoyQBmqo4gnmsdoxzd/DiVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="PpG2D8u/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15028606A333;
	Sun,  6 Dec 2026 21:24:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PpG2D8u/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9773E1F0093B;
	Sun,  6 Dec 2026 21:24:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796592256;
	bh=3vqMOEvSdtlL8E/o9H9HuIsTBjxGi+7/F/0W4usYJvY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PpG2D8u/Mysr2ydNVRqjUTjxlrYKjJLfXJscJjCrC39uNCoUOlUMui+IRfDJ0JyY+
	 vBYk6uI580XLZsSKekgA/yV8cOuLJ9Eg/u3rrcN/tRBNuZ7fPefImvKubz5ImSqtQV
	 4oXql2koCWR4NofQvdElkg4Ca33ybLBGyBlf32Ru3scFsFlakXJmladn7AioVZF0Rk
	 sCrsqFHOUl9tzOwuUK1D0oZZzxV0XpmwCrQSLOLA2ekzv6Y4z1qRtkGCSUlL0ojTew
	 1/5N3QLDBPEbtPpuPopJ/LBbbZMVlqj+tmtnC8BmJ5GoewaBDFdIhm4WisfXrlIIqJ
	 E0rDSGWdEvr8A==
From: Sasha Levin <sashal@kernel.org>
To: kvmarm@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: Sasha Levin <sashal@kernel.org>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Oliver Upton <oupton@kernel.org>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Paolo Bonzini <pbonzini@redhat.com>,
	stable@vger.kernel.org,
	Marc Zyngier <maz@kernel.org>
Subject: Re: [PATCH 7.3.y 0/5] KVM/arm64 stable fixes
Date: Sun,  6 Dec 2026 16:23:56 -0500
Message-ID: <2026-12-06-1-daily-reply-0005@kernel.org>
X-Mailer: git-send-email 2.53.0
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

>     - Bound PINTID during ITE table restore, avoiding the possibility
>       that the guest plants an out-of-range LPI INTID in its own
>       in-memory ITS tables prior to restore.

Queued the series for 7.3, 6.18, 6.12, 6.6 and 6.1, thanks.

-- 
Thanks,
Sasha
